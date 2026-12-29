defmodule Stripe.PaymentIntentPaymentMethodOptionsMandateOptionsBacsDebit do
  use Stripe.Entity
  @moduledoc ""
  (
    defstruct [:reference_prefix]

    @typedoc "The `payment_intent_payment_method_options_mandate_options_bacs_debit` type.\n\n  * `reference_prefix` Prefix used to generate the Mandate reference. Must be at most 12 characters long. Must consist of only uppercase letters, numbers, spaces, or the following special characters: '/', '_', '-', '&', '.'. Cannot begin with 'DDIC' or 'STRIPE'.\n"
    @type t :: %__MODULE__{reference_prefix: binary}
  )
end