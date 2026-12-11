defmodule Stripe.StubbedHTTP do
  @moduledoc """
  A test-only `:http_module` that returns a canned response and reports every
  request it receives to the process that installed it. No network and no
  stripe-mock are needed.

  Because it swaps global application config, tests using it must not be `async`.

      setup do
        Stripe.StubbedHTTP.install({:ok, 200, [], "{}"})
      end
  """

  @doc """
  Installs the stub with a canned `response`, restoring the previous
  `:http_module` when the test exits. Requests are sent to the caller as
  `{:http_request, method, url, headers, body, opts}`.
  """
  def install(response) do
    previous = Application.get_env(:stripity_stripe, :http_module)
    Application.put_env(:stripity_stripe, :http_module, __MODULE__)
    Application.put_env(:stripity_stripe, :stubbed_http, {self(), response})

    ExUnit.Callbacks.on_exit(fn ->
      Application.delete_env(:stripity_stripe, :stubbed_http)

      case previous do
        nil -> Application.delete_env(:stripity_stripe, :http_module)
        module -> Application.put_env(:stripity_stripe, :http_module, module)
      end
    end)

    :ok
  end

  @doc "Replaces the canned response for the current test."
  def respond_with(response) do
    {pid, _} = Application.fetch_env!(:stripity_stripe, :stubbed_http)
    Application.put_env(:stripity_stripe, :stubbed_http, {pid, response})
  end

  @doc false
  def request(method, url, headers, body, opts) do
    {pid, response} = Application.fetch_env!(:stripity_stripe, :stubbed_http)
    send(pid, {:http_request, method, url, headers, body, opts})
    response
  end
end
