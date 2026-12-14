defmodule Stripe.PaymentIntentNextActionKonbini do
  use Stripe.Entity
  @moduledoc ""
  (
    defstruct [:expires_at, :hosted_voucher_url, :stores]

    @typedoc "The `payment_intent_next_action_konbini` type.\n\n  * `expires_at` The timestamp at which the pending Konbini payment expires.\n  * `hosted_voucher_url` The URL for the Konbini payment instructions page, which allows customers to view and print a Konbini voucher.\n  * `stores` \n"
    @type t :: %__MODULE__{
            expires_at: integer,
            hosted_voucher_url: binary | nil,
            stores: Stripe.PaymentIntentNextActionKonbiniStores.t()
          }
  )
end