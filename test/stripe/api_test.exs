defmodule Stripe.APITest do
  use Stripe.StripeCase
  import Mox

  def telemetry_handler_fn(name, measurements, metadata, _config) do
    send(self(), {:telemetry_event, name, measurements, metadata})
  end

  test "works with non existent responses without issue" do
    {:error, %Stripe.Error{extra: %{http_status: 404}}} =
      Stripe.API.request(%{}, :get, "/", %{}, [])
  end

  test "request_id is a string" do
    {:error, %Stripe.Error{request_id: "req_123"}} = Stripe.API.request(%{}, :get, "/", %{}, [])
  end

  test "oauth_request works" do
    verify_on_exit!()

    expect(Stripe.APIMock, :oauth_request, fn method, _endpoint, _body -> method end)

    assert Stripe.APIMock.oauth_request(:post, "www", %{body: "body"}) == :post
  end

  describe "generate_idempotency_key" do
    test "returns string value" do
      key = Stripe.API.generate_idempotency_key()

      assert key
      assert is_binary(key)
    end

    test "returns unique value" do
      key1 = Stripe.API.generate_idempotency_key()
      key2 = Stripe.API.generate_idempotency_key()

      assert key1 != key2
    end
  end

  describe "should_retry?" do
    test "given timeout error" do
      assert Stripe.API.should_retry?({:error, :timeout})
    end

    test "given connection timeout error" do
      assert Stripe.API.should_retry?({:error, :connect_timeout})
    end

    test "given connection refused error" do
      assert Stripe.API.should_retry?({:error, :econnrefused})
    end

    test "given other error" do
      refute Stripe.API.should_retry?({:error, :unknown})
    end

    test "given HTTP 200 response" do
      refute Stripe.API.should_retry?({:ok, 200, [], ""})
    end

    test "given attempts greater than max_attempts" do
      refute Stripe.API.should_retry?({:error, :timeout}, 2, max_attempts: 1)
    end

    test "given attempts less than max_attempts" do
      assert Stripe.API.should_retry?({:error, :timeout}, 0, max_attempts: 1)
    end

    test "given attempts equals to max_attempts" do
      refute Stripe.API.should_retry?({:error, :timeout}, 1, max_attempts: 1)
    end
  end

  describe "backoff" do
    test "given attempts = 0" do
      backoff = Stripe.API.backoff(0, base_backoff: 10, max_backoff: 100)
      assert backoff == 10
    end

    test "given attempts = 1" do
      backoff = Stripe.API.backoff(1, base_backoff: 10, max_backoff: 100)
      assert backoff in 10..20
    end

    test "given attempts = 2" do
      backoff = Stripe.API.backoff(2, base_backoff: 10, max_backoff: 100)
      assert backoff in 20..40
    end
  end

  describe "telemetry" do
    test "requests emit :start, :stop telemetry events", %{test: test} do
      handler_id = "#{test}"

      :telemetry.attach_many(
        handler_id,
        [[:stripe, :request, :start], [:stripe, :request, :stop]],
        &__MODULE__.telemetry_handler_fn/4,
        nil
      )

      on_exit(fn -> :telemetry.detach(handler_id) end)

      Stripe.API.request(%{query: ~s|email: "test@example.com"|}, :get, "/v1/customers/search", %{}, [])

      assert_received({
        :telemetry_event,
        [:stripe, :request, :start],
        %{monotonic_time: _},
        %{telemetry_span_context: _}
      })

      assert_received({
        :telemetry_event,
        [:stripe, :request, :stop],
        %{monotonic_time: _, duration: _},
        %{
          http_method: :get,
          http_retry_count: 0,
          http_status_code: 200,
          http_url: http_url,
          stripe_api_version: _,
          stripe_api_endpoint: "/v1/customers/search",
          telemetry_span_context: _
        }
      })

      assert String.ends_with?(http_url, "/v1/customers/search")
      assert not String.contains?(http_url, "test@example.com")
    end
  end

  test "gets default api version" do
    Stripe.API.request(%{}, :get, "/v1/products", %{}, [])
    assert_stripe_requested(:get, "/v1/products", headers: {"Stripe-Version", "2025-11-17.clover"})
  end

  test "can set custom api version" do
    Stripe.API.request(%{}, :get, "/v1/products", %{}, api_version: "2019-05-16; checkout_sessions_beta=v1")

    assert_stripe_requested(:get, "/v1/products", headers: {"Stripe-Version", "2019-05-16; checkout_sessions_beta=v1"})
  end

  defmodule V2HackneyMock do
    def request(method, url, headers, body, opts) do
      send(self(), {:v2_request, method, url, headers, body, opts})
      {:ok, 200, [], Jason.encode!(%{ok: true})}
    end
  end

  defp use_v2_http_mock do
    previous = Application.get_env(:stripity_stripe, :http_module)
    Application.put_env(:stripity_stripe, :http_module, V2HackneyMock)
    on_exit(fn -> Application.put_env(:stripity_stripe, :http_module, previous) end)
  end

  test "v2 requests use JSON, v2 headers, context, and a supplied idempotency key" do
    use_v2_http_mock()

    assert {:ok, %{"ok" => true}} =
             Stripe.API.request_v2(
               %{nickname: "Primary"},
               :post,
               "money_management/financial_accounts",
               %{},
               context: "acct_123",
               idempotency_key: "idem_123"
             )

    assert_receive {:v2_request, :post, url, headers, body, _opts}
    headers = Map.new(headers)
    assert url == stripe_base_url() <> "/v2/money_management/financial_accounts"
    assert Jason.decode!(body) == %{"nickname" => "Primary"}
    assert headers["Content-Type"] == "application/json"
    assert headers["Stripe-Version"] == "2026-09-30.preview"
    assert headers["User-Agent"] =~ "Stripe/v2"
    assert headers["Stripe-Context"] == "acct_123"
    assert headers["Idempotency-Key"] == "idem_123"
    assert headers["Authorization"] == "Bearer sk_test_123"
  end

  test "v2 DELETE requests generate an idempotency key and send no body" do
    use_v2_http_mock()

    assert {:ok, _} =
             Stripe.API.request_v2(
               %{},
               :delete,
               "/money_management/outbound_payments/obp_123",
               %{},
               []
             )

    assert_receive {:v2_request, :delete, url, headers, "", _opts}
    headers = Map.new(headers)
    assert url == stripe_base_url() <> "/v2/money_management/outbound_payments/obp_123"
    assert is_binary(headers["Idempotency-Key"])
    assert headers["Idempotency-Key"] != ""
  end

  test "v2 GET requests encode query params without duplicating the v2 prefix" do
    use_v2_http_mock()

    assert {:ok, _} = Stripe.API.request_v2(%{limit: 2}, :get, "/v2/core/events", %{}, [])

    assert_receive {:v2_request, :get, url, headers, "", _opts}
    headers = Map.new(headers)
    assert url == stripe_base_url() <> "/v2/core/events?limit=2"
    refute Map.has_key?(headers, "Idempotency-Key")
    refute Map.has_key?(headers, "Stripe-Context")
  end

  defmodule HackneyHeaderMock do
    def request(_, _, headers, _, _) do
      kv_headers = Enum.reduce(headers, %{}, fn {k, v}, acc -> Map.put(acc, k, v) end)

      {:ok, 200, headers, Jason.encode!(kv_headers)}
    end
  end

  test "oauth_request sets authorization header for deauthorize request" do
    prev_mod = Application.get_env(:stripity_stripe, :http_module)

    Application.put_env(:stripity_stripe, :http_module, HackneyHeaderMock)

    on_exit(fn -> Application.put_env(:stripity_stripe, :http_module, prev_mod) end)

    {:ok, body} = Stripe.API.oauth_request(:post, "deauthorize", %{})
    assert body["Authorization"] == "Bearer sk_test_123"

    {:ok, body} = Stripe.API.oauth_request(:post, "deauthorize", %{}, "1234")
    assert body["Authorization"] == "Bearer 1234"

    {:ok, body} = Stripe.API.oauth_request(:post, "token", %{})
    refute Map.has_key?(body, "Authorization")
  end

  test "requests do not set the connection header" do
    prev_mod = Application.get_env(:stripity_stripe, :http_module)

    Application.put_env(:stripity_stripe, :http_module, HackneyHeaderMock)

    on_exit(fn -> Application.put_env(:stripity_stripe, :http_module, prev_mod) end)

    {:ok, body} = Stripe.API.request(%{}, :get, "/v1/products", %{}, [])

    refute Map.has_key?(body, "Connection")
    refute Map.has_key?(body, "connection")

    assert Map.has_key?(body, "Accept")
    assert Map.has_key?(body, "Accept-Encoding")
  end

  test "reads hackney timeout opts from config" do
    # Return request opts as response body
    defmodule HackneyMock2 do
      def request(_, _, headers, _, opts) do
        kv_opts =
          Enum.reduce(opts, %{}, fn opt, acc ->
            case opt do
              {k, v} ->
                Map.put(acc, k, v)

              _ ->
                Map.put(acc, opt, opt)
            end
          end)

        {:ok, 200, headers, Jason.encode!(kv_opts)}
      end
    end

    prev_mod = Application.get_env(:stripity_stripe, :http_module)

    Application.put_env(:stripity_stripe, :http_module, HackneyMock2)

    on_exit(fn -> Application.put_env(:stripity_stripe, :http_module, prev_mod) end)

    {:ok, request_opts} = Stripe.API.request(%{}, :get, "/", %{}, [])
    refute Map.has_key?(request_opts, "connect_timeout")
    refute Map.has_key?(request_opts, "recv_timeout")

    Application.put_env(:stripity_stripe, :hackney_opts, [
      {:connect_timeout, 1000},
      {:recv_timeout, 5000}
    ])

    {:ok, request_opts} = Stripe.API.oauth_request(:post, "token", %{})
    assert request_opts["connect_timeout"] == 1000
    assert request_opts["recv_timeout"] == 5000

    {:ok, request_opts} = Stripe.API.request(%{}, :get, "/", %{}, [])
    assert request_opts["connect_timeout"] == 1000
    assert request_opts["recv_timeout"] == 5000
  end
end
