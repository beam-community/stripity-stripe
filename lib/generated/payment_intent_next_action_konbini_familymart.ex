defmodule Stripe.PaymentIntentNextActionKonbiniFamilymart do
  use Stripe.Entity
  @moduledoc ""
  (
    defstruct [:confirmation_number, :payment_code]

    @typedoc "The `payment_intent_next_action_konbini_familymart` type.\n\n  * `confirmation_number` The confirmation number.\n  * `payment_code` The payment code.\n"
    @type t :: %__MODULE__{confirmation_number: binary, payment_code: binary}
  )
end