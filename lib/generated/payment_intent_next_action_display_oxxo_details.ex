defmodule Stripe.PaymentIntentNextActionDisplayOxxoDetails do
  use Stripe.Entity
  @moduledoc ""
  (
    defstruct [:expires_after, :hosted_voucher_url, :number]

    @typedoc "The `payment_intent_next_action_display_oxxo_details` type.\n\n  * `expires_after` The timestamp after which the OXXO voucher expires.\n  * `hosted_voucher_url` The URL for the hosted OXXO voucher page, which allows customers to view and print an OXXO voucher.\n  * `number` OXXO reference number.\n"
    @type t :: %__MODULE__{
            expires_after: integer | nil,
            hosted_voucher_url: binary | nil,
            number: binary | nil
          }
  )
end