defmodule Stripe.PaymentMethodKrCard do
  use Stripe.Entity
  @moduledoc ""
  (
    defstruct [:brand, :last4]

    @typedoc "The `payment_method_kr_card` type.\n\n  * `brand` The local credit or debit card brand.\n  * `last4` The last four digits of the card. This may not be present for American Express cards.\n"
    @type t :: %__MODULE__{brand: binary | nil, last4: binary | nil}
  )
end