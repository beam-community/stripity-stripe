defmodule Stripe.PaymentIntentNextActionBoleto do
  use Stripe.Entity
  @moduledoc ""
  (
    defstruct [:expires_at, :hosted_voucher_url, :number, :pdf]

    @typedoc "The `payment_intent_next_action_boleto` type.\n\n  * `expires_at` The timestamp after which the boleto expires.\n  * `hosted_voucher_url` The URL to the hosted boleto voucher page, which allows customers to view the boleto voucher.\n  * `number` The boleto number.\n  * `pdf` The URL to the downloadable boleto voucher PDF.\n"
    @type t :: %__MODULE__{
            expires_at: integer | nil,
            hosted_voucher_url: binary | nil,
            number: binary | nil,
            pdf: binary | nil
          }
  )
end