defmodule Stripe.Connect.OAuthTest do
  use ExUnit.Case

  import Mox

  alias Stripe.Connect.{OAuth, OAuthMock}

  test "oauth methods works" do
    verify_on_exit!()

    expect(Stripe.APIMock, :oauth_request, fn method, _endpoint, _body -> method end)

    OAuthMock
    |> expect(:token, fn url -> Stripe.APIMock.oauth_request(:post, url, %{body: "body"}) end)
    |> expect(:deauthorize_url, fn url -> url end)
    |> expect(:authorize_url, fn %{url: url} -> url end)

    assert OAuthMock.token("1234") == :post
    assert OAuthMock.authorize_url(%{url: "www"}) == "www"
    assert OAuthMock.deauthorize_url("www.google.com") == "www.google.com"
  end

  describe "authorize_url/2" do
    test "retrurn standard account by default" do
      assert OAuth.authorize_url() =~ ~r/^https:\/\/connect.stripe.com/
    end

    test "retrurn express account url" do
      assert OAuth.authorize_url(%{}, :express) =~
               ~r/^https:\/\/connect.stripe.com\/express/
    end
  end

  describe "authorize_url/2 parameters" do
    setup do
      previous = Application.get_env(:stripity_stripe, :connect_client_id)
      Application.put_env(:stripity_stripe, :connect_client_id, "ca_test_client")

      on_exit(fn ->
        case previous do
          nil -> Application.delete_env(:stripity_stripe, :connect_client_id)
          value -> Application.put_env(:stripity_stripe, :connect_client_id, value)
        end
      end)
    end

    defp query_of(url), do: url |> URI.parse() |> Map.fetch!(:query) |> URI.decode_query()

    test "standard accounts use /oauth/authorize with the configured defaults" do
      url = OAuth.authorize_url()
      uri = URI.parse(url)

      assert uri.scheme == "https"
      assert uri.host == "connect.stripe.com"
      assert uri.path == "/oauth/authorize"

      assert query_of(url) == %{
               "client_id" => "ca_test_client",
               "response_type" => "code",
               "scope" => "read_write"
             }
    end

    test "express accounts use /express/oauth/authorize" do
      uri = %{} |> OAuth.authorize_url(:express) |> URI.parse()

      assert uri.host == "connect.stripe.com"
      assert uri.path == "/express/oauth/authorize"
    end

    test "passes through state, redirect_uri and scope overrides" do
      params =
        %{
          state: "csrf-token",
          redirect_uri: "https://example.com/callback?x=1",
          scope: "read_only"
        }
        |> OAuth.authorize_url()
        |> query_of()

      assert params["state"] == "csrf-token"
      assert params["redirect_uri"] == "https://example.com/callback?x=1"
      assert params["scope"] == "read_only"
      assert params["client_id"] == "ca_test_client"
      assert params["response_type"] == "code"
    end

    test "a provided client_id overrides the configured one" do
      params = %{client_id: "ca_override"} |> OAuth.authorize_url() |> query_of()

      assert params["client_id"] == "ca_override"
    end

    test "encodes nested stripe_user data" do
      url = OAuth.authorize_url(%{stripe_user: %{email: "a@example.com", country: "US"}})
      params = query_of(url)

      assert params["stripe_user[email]"] == "a@example.com"
      assert params["stripe_user[country]"] == "US"
    end

    test "ignores keys that are not valid authorize parameters" do
      params = %{bogus: "nope", always_prompt: "true"} |> OAuth.authorize_url() |> query_of()

      refute Map.has_key?(params, "bogus")
      assert params["always_prompt"] == "true"
    end
  end

  describe "token/2" do
    setup do
      Stripe.StubbedHTTP.install(
        {:ok, 200, [], Jason.encode!(%{"access_token" => "sk_connected", "stripe_user_id" => "acct_1"})}
      )
    end

    test "exchanges the code using the configured api key as client secret" do
      assert {:ok, result} = OAuth.token("ac_code")
      assert result.access_token == "sk_connected"
      assert result.stripe_user_id == "acct_1"

      assert_received {:http_request, :post, "https://connect.stripe.com/oauth/token", headers, body, _opts}

      assert URI.decode_query(body) == %{
               "client_secret" => "sk_test_123",
               "code" => "ac_code",
               "grant_type" => "authorization_code"
             }

      refute List.keymember?(headers, "Authorization", 0)
    end

    test "uses the api_key option as the client secret" do
      assert {:ok, _} = OAuth.token("ac_code", api_key: "sk_test_override")

      assert_received {:http_request, :post, _url, _headers, body, _opts}
      assert URI.decode_query(body)["client_secret"] == "sk_test_override"
    end

    test "returns Stripe errors" do
      body = Jason.encode!(%{"error" => "invalid_grant", "error_description" => "Authorization code expired"})
      Stripe.StubbedHTTP.respond_with({:ok, 400, [{"Request-Id", "req_oauth"}], body})

      assert {:error, %Stripe.Error{source: :stripe, request_id: "req_oauth", extra: %{http_status: 400}}} =
               OAuth.token("expired")
    end

    test "returns network errors" do
      Stripe.StubbedHTTP.respond_with({:error, :econnrefused})

      assert {:error, %Stripe.Error{source: :network, code: :network_error}} = OAuth.token("ac_code")
    end
  end

  describe "deauthorize/1" do
    setup do
      previous = Application.get_env(:stripity_stripe, :connect_client_id)
      Application.put_env(:stripity_stripe, :connect_client_id, "ca_test_client")

      on_exit(fn ->
        case previous do
          nil -> Application.delete_env(:stripity_stripe, :connect_client_id)
          value -> Application.put_env(:stripity_stripe, :connect_client_id, value)
        end
      end)

      Stripe.StubbedHTTP.install({:ok, 200, [], Jason.encode!(%{"stripe_user_id" => "acct_1"})})
    end

    test "posts the client id and account id with the platform key as bearer auth" do
      assert {:ok, result} = OAuth.deauthorize("acct_1")
      assert result.stripe_user_id == "acct_1"

      assert_received {:http_request, :post, "https://connect.stripe.com/oauth/deauthorize", headers, body, _opts}

      assert URI.decode_query(body) == %{"client_id" => "ca_test_client", "stripe_user_id" => "acct_1"}
      assert {"Authorization", "Bearer sk_test_123"} in headers
    end

    test "returns Stripe errors" do
      Stripe.StubbedHTTP.respond_with({:ok, 401, [], ""})

      assert {:error, %Stripe.Error{code: :unauthorized}} = OAuth.deauthorize("acct_1")
    end
  end
end
