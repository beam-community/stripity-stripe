defmodule Stripe.PaymentIntentNextActionRedirectToUrl do
  use Stripe.Entity
  @moduledoc ""
  (
    defstruct [:return_url, :url]

    @typedoc "The `payment_intent_next_action_redirect_to_url` type.\n\n  * `return_url` If the customer does not exit their browser while authenticating, they will be redirected to this specified URL after completion.\n  * `url` The URL you must redirect your customer to in order to authenticate the payment.\n"
    @type t :: %__MODULE__{return_url: binary | nil, url: binary | nil}
  )
end