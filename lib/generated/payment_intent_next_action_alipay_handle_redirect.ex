defmodule Stripe.PaymentIntentNextActionAlipayHandleRedirect do
  use Stripe.Entity
  @moduledoc ""
  (
    defstruct [:native_data, :native_url, :return_url, :url]

    @typedoc "The `payment_intent_next_action_alipay_handle_redirect` type.\n\n  * `native_data` The native data to be used with Alipay SDK you must redirect your customer to in order to authenticate the payment in an Android App.\n  * `native_url` The native URL you must redirect your customer to in order to authenticate the payment in an iOS App.\n  * `return_url` If the customer does not exit their browser while authenticating, they will be redirected to this specified URL after completion.\n  * `url` The URL you must redirect your customer to in order to authenticate the payment.\n"
    @type t :: %__MODULE__{
            native_data: binary | nil,
            native_url: binary | nil,
            return_url: binary | nil,
            url: binary | nil
          }
  )
end