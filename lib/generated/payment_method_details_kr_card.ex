defmodule Stripe.PaymentMethodDetailsKrCard do
  use Stripe.Entity
  @moduledoc ""
  (
    defstruct [:brand, :buyer_id, :last4, :transaction_id]

    @typedoc "The `payment_method_details_kr_card` type.\n\n  * `brand` The local credit or debit card brand.\n  * `buyer_id` A unique identifier for the buyer as determined by the local payment processor.\n  * `last4` The last four digits of the card. This may not be present for American Express cards.\n  * `transaction_id` The Korean Card transaction ID associated with this payment.\n"
    @type t :: %__MODULE__{
            brand: binary | nil,
            buyer_id: binary | nil,
            last4: binary | nil,
            transaction_id: binary | nil
          }
  )
end