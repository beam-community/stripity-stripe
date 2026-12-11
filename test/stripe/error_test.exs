defmodule Stripe.ErrorTest do
  @moduledoc false

  use ExUnit.Case, async: true

  alias Stripe.Error

  describe "from_stripe_error/3" do
    test "works with no error data" do
      error = Error.from_stripe_error(400, nil, "id")
      assert error.code == :bad_request
      assert error.extra.http_status == 400

      message = "The request was unacceptable, often due to missing a required parameter."
      assert error.message == message

      assert error.request_id == "id"
      assert error.source == :stripe
      assert error.user_message == nil
    end

    test "works with an invalid request error due to an unexpected param" do
      error_data = %{
        "message" => "Received unknown parameter: type",
        "param" => "type",
        "type" => "invalid_request_error"
      }

      error = Error.from_stripe_error(400, error_data, "id")
      assert error.code == :invalid_request_error
      assert error.extra.http_status == 400
      assert error.extra.param == "type"
      assert error.extra.raw_error == error_data
      assert error.message == "Received unknown parameter: type"
      assert error.request_id == "id"
      assert error.source == :stripe
      assert error.user_message == nil
    end

    test "generates message if error payload does not have one" do
      error_data = %{
        "type" => "invalid_request_error"
      }

      error = Error.from_stripe_error(400, error_data, "id")
      assert error.code == :invalid_request_error
      assert error.extra.http_status == 400
      assert error.extra.raw_error == error_data
      assert error.message == "Your request had invalid parameters."
      assert error.request_id == "id"
      assert error.source == :stripe
      assert error.user_message == nil
    end

    test "falls back to the HTTP status when the error payload has no type" do
      error = Error.from_stripe_error(500, %{"message" => "something odd"}, "id")

      assert error.code == :server_error
      assert error.message == "Something went wrong on Stripe's end."
      assert error.extra == %{http_status: 500}
      assert error.request_id == "id"
    end

    test "works with a nil request id" do
      error = Error.from_stripe_error(404, nil, nil)

      assert error.code == :not_found
      assert error.request_id == nil
    end

    test "maps HTTP statuses to codes and messages when there is no error data" do
      for {status, code, message} <- [
            {400, :bad_request, "The request was unacceptable, often due to missing a required parameter."},
            {401, :unauthorized, "No valid API key provided."},
            {402, :request_failed, "The parameters were valid but the request failed."},
            {404, :not_found, "The requested resource doesn't exist."},
            {409, :conflict,
             "The request conflicts with another request (perhaps due to using the same idempotent key)."},
            {429, :too_many_requests,
             "Too many requests hit the API too quickly. We recommend an exponential backoff of your requests."},
            {500, :server_error, "Something went wrong on Stripe's end."},
            {502, :server_error, "Something went wrong on Stripe's end."},
            {503, :server_error, "Something went wrong on Stripe's end."},
            {504, :server_error, "Something went wrong on Stripe's end."},
            {418, :unknown_error, "An unknown HTTP code of 418 was received."},
            {501, :unknown_error, "An unknown HTTP code of 501 was received."}
          ] do
        error = Error.from_stripe_error(status, nil, "req")

        assert error.source == :stripe
        assert error.code == code, "status #{status}"
        assert error.message == message, "status #{status}"
        assert error.extra == %{http_status: status}
        assert error.user_message == nil
      end
    end

    test "card errors expose a user message and the decline details" do
      error_data = %{
        "type" => "card_error",
        "code" => "card_declined",
        "decline_code" => "insufficient_funds",
        "message" => "Your card has insufficient funds.",
        "param" => "number",
        "charge" => "ch_123"
      }

      error = Error.from_stripe_error(402, error_data, "req_1")

      assert error.code == :card_error
      assert error.message == "Your card has insufficient funds."
      assert error.user_message == "Your card has insufficient funds."

      assert error.extra == %{
               raw_error: error_data,
               http_status: 402,
               card_code: :card_declined,
               decline_code: "insufficient_funds",
               param: "number",
               charge_id: "ch_123"
             }
    end

    test "only includes optional extras that are present" do
      error = Error.from_stripe_error(400, %{"type" => "card_error"}, "id")

      assert error.extra |> Map.keys() |> Enum.sort() == [:http_status, :raw_error]
      assert error.message == "The card could not be charged for some reason."
    end

    test "generates a default message for each error type" do
      for {type, code, message} <- [
            {"api_connection_error", :api_connection_error, "The connection to Stripe's API failed."},
            {"api_error", :api_error, "An internal Stripe error occurred. This is usually temporary."},
            {"authentication_error", :authentication_error,
             "You failed to properly authenticate yourself in the request."},
            {"card_error", :card_error, "The card could not be charged for some reason."},
            {"invalid_request_error", :invalid_request_error, "Your request had invalid parameters."},
            {"rate_limit_error", :rate_limit_error,
             "Too many requests hit the API too quickly. We recommend an exponential backoff of your requests."},
            {"validation_error", :validation_error, "A client-side library failed to validate a field."}
          ] do
        error = Error.from_stripe_error(400, %{"type" => type}, "id")

        assert error.code == code
        assert error.message == message
        # only card errors carry a user-facing message
        assert error.user_message == nil or code == :card_error
      end
    end

    test "non-card errors never set a user message even when Stripe sends one" do
      error = Error.from_stripe_error(400, %{"type" => "api_error", "message" => "boom"}, "id")

      assert error.message == "boom"
      assert error.user_message == nil
    end
  end

  describe "from_hackney_error/1" do
    test "wraps the client reason as a network error" do
      error = Error.from_hackney_error(:econnrefused)

      assert error.source == :network
      assert error.code == :network_error
      assert error.request_id == nil
      assert error.extra == %{hackney_reason: :econnrefused}
      assert error.message =~ "network request"
      assert error.message =~ ":econnrefused"
    end

    test "keeps arbitrary reasons intact" do
      reason = {:closed, "socket"}

      assert Error.from_hackney_error(reason).extra.hackney_reason == reason
    end
  end

  describe "new/1" do
    test "builds an error from keyword fields" do
      error = Error.new(source: :internal, code: :invalid_endpoint, message: "bad")

      assert %Error{source: :internal, code: :invalid_endpoint, message: "bad"} = error
    end

    test "requires source, code and message" do
      assert_raise ArgumentError, fn -> Error.new(source: :internal) end
    end
  end
end
