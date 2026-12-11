defmodule Stripe.RequestTest do
  use ExUnit.Case

  alias Stripe.Request

  describe "object expansion" do
    test "prefix_expansions/2 should apply the given prefix to the expansion values" do
      opts = [expand: ["balance_transaction"]]
      request = Request.prefix_expansions(%Request{opts: opts})
      expansions = Keyword.get(request.opts, :expand)

      assert expansions == ["data.balance_transaction"]
    end

    test "prefix_expansions/2 should apply the given prefix to multiple expansion values" do
      opts = [expand: ["balance_transaction", "customer"]]
      request = Request.prefix_expansions(%Request{opts: opts})
      expansions = Keyword.get(request.opts, :expand)

      assert expansions == ["data.balance_transaction", "data.customer"]
    end

    test "prefix_expansions/2 should return the original opts if no expansions specified" do
      opts = []
      request = Request.prefix_expansions(%Request{opts: opts})

      assert request.opts == opts
    end
  end

  describe "new_request/2" do
    test "new_request/1 extracts headers from options and puts it on headers" do
      new_request = Request.new_request(headers: %{foo: "bar"})

      assert new_request.headers == %{
               foo: "bar"
             }
    end
  end

  describe "builder functions" do
    test "put_endpoint/2, put_method/2 and put_param/3 set their fields" do
      request =
        Request.new_request()
        |> Request.put_endpoint("customers")
        |> Request.put_method(:post)
        |> Request.put_param(:email, "a@example.com")

      assert request.endpoint == "customers"
      assert request.method == :post
      assert request.params == %{email: "a@example.com"}
    end

    test "put_method/2 rejects unsupported methods" do
      assert_raise FunctionClauseError, fn -> Request.put_method(Request.new_request(), :trace) end
    end

    test "put_params/2 merges maps and keyword lists" do
      request =
        Request.new_request()
        |> Request.put_params(%{a: 1, b: 2})
        |> Request.put_params(b: 3, c: 4)

      assert request.params == %{a: 1, b: 3, c: 4}
    end

    test "cast_to_id/2 merges the keys to cast" do
      request =
        Request.new_request()
        |> Request.cast_to_id([:customer])
        |> Request.cast_to_id([:source, :customer])

      assert MapSet.equal?(request.cast_to_id, MapSet.new([:customer, :source]))
    end

    test "new_request/2 merges explicit headers over option headers" do
      request = Request.new_request([headers: %{a: 1, b: 2}], %{b: 3})

      assert request.headers == %{a: 1, b: 3}
    end

    test "get_id!/1 accepts ids and structs with ids" do
      assert Request.get_id!("cus_1") == "cus_1"
      assert Request.get_id!(%{id: "cus_2"}) == "cus_2"
    end

    test "get_id!/1 raises without an id" do
      assert_raise RuntimeError, ~r/must provide an ID/, fn -> Request.get_id!(%{id: nil}) end
      assert_raise RuntimeError, ~r/must provide an ID/, fn -> Request.get_id!(123) end
    end
  end

  describe "make_request/1" do
    setup do
      Stripe.StubbedHTTP.install({:ok, 200, [], ~s({"object":"customer","id":"cus_1"})})
    end

    defp customers_request(opts \\ []) do
      opts
      |> Request.new_request()
      |> Request.put_endpoint("/v1/customers/cus_1")
      |> Request.put_method(:get)
    end

    test "returns a struct by default" do
      assert {:ok, %Stripe.Customer{id: "cus_1"}} = Request.make_request(customers_request())

      assert_received {:http_request, :get, url, _headers, "", _opts}
      assert String.ends_with?(url, "/v1/customers/cus_1")
    end

    test "returns the decoded map with response_as: :map" do
      request = customers_request(response_as: :map)

      assert {:ok, %{"object" => "customer", "id" => "cus_1"}} = Request.make_request(request)
    end

    test "returns the encoded JSON with response_as: :raw" do
      request = customers_request(response_as: :raw)

      assert {:ok, raw} = Request.make_request(request)

      assert is_binary(raw)
      assert Jason.decode!(raw) == %{"object" => "customer", "id" => "cus_1"}
    end

    test "evaluates an endpoint function with the params" do
      request =
        Request.new_request()
        |> Request.put_endpoint(fn %{id: id} -> "/v1/customers/#{id}" end)
        |> Request.put_method(:get)
        |> Request.put_param(:id, "cus_9")

      assert {:ok, _} = Request.make_request(%{request | opts: [response_as: :map]})
      assert_received {:http_request, :get, url, _, _, _}
      assert String.starts_with?(url, Application.get_env(:stripity_stripe, :api_base_url) <> "/v1/customers/cus_9")
    end

    test "errors when the endpoint function returns a non-string" do
      request =
        Request.new_request()
        |> Request.put_endpoint(fn _ -> :nope end)
        |> Request.put_method(:get)

      assert {:error, %Stripe.Error{source: :internal, code: :endpoint_fun_invalid_result} = error} =
               Request.make_request(request)

      assert error.message =~ ":nope"
      refute_received {:http_request, _, _, _, _, _}
    end

    test "errors when the endpoint is neither a string nor a function" do
      request = %{Request.new_request() | endpoint: 123, method: :get}

      assert {:error, %Stripe.Error{source: :internal, code: :invalid_endpoint}} = Request.make_request(request)
      refute_received {:http_request, _, _, _, _, _}
    end

    test "casts structs in cast_to_id params to their ids before sending" do
      request =
        [response_as: :map]
        |> Request.new_request()
        |> Request.put_endpoint("/v1/charges")
        |> Request.put_method(:post)
        |> Request.put_param(:customer, %Stripe.Customer{id: "cus_42"})
        |> Request.put_param(:source, "src_1")
        |> Request.cast_to_id([:customer, :source])

      assert {:ok, _} = Request.make_request(request)
      assert_received {:http_request, :post, _url, _headers, body, _opts}
      assert body =~ "customer=cus_42"
      assert body =~ "source=src_1"
    end

    test "sends params in the query string for GET requests" do
      request =
        [response_as: :map]
        |> customers_request()
        |> Request.put_param(:limit, 3)

      assert {:ok, _} = Request.make_request(request)
      assert_received {:http_request, :get, url, _, "", _}
      assert url =~ "limit=3"
    end

    test "encodes expand values in the query string" do
      request = customers_request(response_as: :map, expand: ["default_source"])

      assert {:ok, _} = Request.make_request(request)
      assert_received {:http_request, :get, url, _, _, _}
      assert url =~ "expand"
      assert url =~ "default_source"
    end
  end

  describe "make_request/1 error responses" do
    setup do
      Stripe.StubbedHTTP.install({:ok, 200, [], "{}"})
    end

    defp failing_request do
      Request.new_request()
      |> Request.put_endpoint("/v1/customers")
      |> Request.put_method(:get)
    end

    test "decodes Stripe's error payload and request id" do
      body =
        Jason.encode!(%{
          "error" => %{
            "type" => "card_error",
            "code" => "card_declined",
            "message" => "Your card was declined.",
            "decline_code" => "generic_decline"
          }
        })

      Stripe.StubbedHTTP.respond_with({:ok, 402, [{"Request-Id", "req_abc"}], body})

      assert {:error, %Stripe.Error{} = error} = Request.make_request(failing_request())
      assert error.source == :stripe
      assert error.code == :card_error
      assert error.request_id == "req_abc"
      assert error.user_message == "Your card was declined."
      assert error.extra.card_code == :card_declined
      assert error.extra.decline_code == "generic_decline"
      assert error.extra.http_status == 402
    end

    test "falls back to the HTTP status for an empty body" do
      Stripe.StubbedHTTP.respond_with({:ok, 402, [], ""})

      assert {:error, %Stripe.Error{code: :request_failed, source: :stripe, request_id: nil}} =
               Request.make_request(failing_request())
    end

    test "falls back to the HTTP status for a body that is not JSON" do
      Stripe.StubbedHTTP.respond_with({:ok, 503, [], "<html>Service Unavailable</html>"})

      assert {:error, %Stripe.Error{code: :server_error, extra: %{http_status: 503}}} =
               Request.make_request(failing_request())
    end

    test "maps assorted statuses" do
      for {status, code} <- [
            {400, :bad_request},
            {401, :unauthorized},
            {404, :not_found},
            {409, :conflict},
            {429, :too_many_requests},
            {500, :server_error},
            {504, :server_error},
            {418, :unknown_error}
          ] do
        Stripe.StubbedHTTP.respond_with({:ok, status, [], ""})

        assert {:error, %Stripe.Error{code: ^code}} = Request.make_request(failing_request())
      end
    end

    test "does not retry non-idempotent-keyed requests on 409/429" do
      Stripe.StubbedHTTP.respond_with({:ok, 429, [], ""})

      assert {:error, %Stripe.Error{code: :too_many_requests}} = Request.make_request(failing_request())

      assert_received {:http_request, :get, _, _, _, _}
      refute_received {:http_request, _, _, _, _, _}
    end

    test "wraps client failures as network errors" do
      for reason <- [:econnrefused, :timeout, :nxdomain, {:tls_alert, :bad_certificate}] do
        Stripe.StubbedHTTP.respond_with({:error, reason})

        assert {:error, %Stripe.Error{source: :network, code: :network_error, extra: %{hackney_reason: ^reason}}} =
                 Request.make_request(failing_request())
      end
    end

    test "decodes Stripe's error payload for a Stripe-reported OAuth-style error description" do
      body = Jason.encode!(%{"error" => "invalid_grant", "error_description" => "bad code"})
      Stripe.StubbedHTTP.respond_with({:ok, 400, [], body})

      assert {:error, %Stripe.Error{source: :stripe, code: :bad_request}} =
               Request.make_request(failing_request())
    end

    test "inflates gzip-encoded success responses" do
      body = :zlib.gzip(~s({"object":"customer","id":"cus_gz"}))
      Stripe.StubbedHTTP.respond_with({:ok, 200, [{"Content-Encoding", "gzip"}], body})

      assert {:ok, %Stripe.Customer{id: "cus_gz"}} = Request.make_request(failing_request())
    end
  end

  describe "make_file_upload_request/1" do
    setup do
      Stripe.StubbedHTTP.install({:ok, 200, [], ~s({"object":"file","id":"file_1"})})
    end

    test "posts multipart parts to the upload endpoint" do
      request =
        Request.new_request()
        |> Request.put_endpoint("/v1/files")
        |> Request.put_method(:post)
        |> Request.put_params(%{file: "/tmp/does-not-matter.png", purpose: "dispute_evidence"})

      assert {:ok, %Stripe.File{id: "file_1"}} = Request.make_file_upload_request(request)

      assert_received {:http_request, :post, url, headers, {:multipart, parts}, _opts}
      assert String.ends_with?(url, "/v1/files")
      assert {:file, "/tmp/does-not-matter.png"} in parts
      assert {"purpose", "dispute_evidence"} in parts
      assert Enum.any?(headers, fn {k, v} -> String.downcase(k) == "content-type" and v =~ "multipart" end)
    end

    test "surfaces API errors" do
      Stripe.StubbedHTTP.respond_with({:ok, 400, [], ""})

      request = Request.new_request() |> Request.put_endpoint("/v1/files") |> Request.put_method(:post)

      assert {:error, %Stripe.Error{code: :bad_request}} = Request.make_file_upload_request(request)
    end

    test "errors on an invalid endpoint" do
      request = %{Request.new_request() | endpoint: nil, method: :post}

      assert {:error, %Stripe.Error{code: :invalid_endpoint}} = Request.make_file_upload_request(request)
    end
  end
end
