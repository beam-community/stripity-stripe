defmodule Stripe.PaymentIntentNextActionDisplayMultibancoDetails do
  use Stripe.Entity
  @moduledoc ""
  (
    defstruct [:entity, :expires_at, :hosted_voucher_url, :reference]

    @typedoc "The `payment_intent_next_action_display_multibanco_details` type.\n\n  * `entity` Entity number associated with this Multibanco payment.\n  * `expires_at` The timestamp at which the Multibanco voucher expires.\n  * `hosted_voucher_url` The URL for the hosted Multibanco voucher page, which allows customers to view a Multibanco voucher.\n  * `reference` Reference number associated with this Multibanco payment.\n"
    @type t :: %__MODULE__{
            entity: binary | nil,
            expires_at: integer | nil,
            hosted_voucher_url: binary | nil,
            reference: binary | nil
          }
  )
end