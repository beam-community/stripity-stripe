defmodule Stripe.PaymentIntentNextActionKonbiniStores do
  use Stripe.Entity
  @moduledoc ""
  (
    defstruct [:familymart, :lawson, :ministop, :seicomart]

    @typedoc "The `payment_intent_next_action_konbini_stores` type.\n\n  * `familymart` FamilyMart instruction details.\n  * `lawson` Lawson instruction details.\n  * `ministop` Ministop instruction details.\n  * `seicomart` Seicomart instruction details.\n"
    @type t :: %__MODULE__{
            familymart: Stripe.PaymentIntentNextActionKonbiniFamilymart.t() | nil,
            lawson: Stripe.PaymentIntentNextActionKonbiniLawson.t() | nil,
            ministop: Stripe.PaymentIntentNextActionKonbiniMinistop.t() | nil,
            seicomart: Stripe.PaymentIntentNextActionKonbiniSeicomart.t() | nil
          }
  )
end