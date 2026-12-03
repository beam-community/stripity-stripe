defmodule Stripe.TaxRateFlatAmount do
  use Stripe.Entity

  @moduledoc "The amount of the tax rate when the `rate_type`` is `flat_amount`. Tax rates with `rate_type` `percentage` can vary based on the transaction, resulting in this field being `null`. This field exposes the amount and currency of the flat tax rate."
  (
    defstruct [:amount, :currency]

    @typedoc "The `tax_rate_flat_amount` type.\n\n  * `amount` Amount of the tax when the `rate_type` is `flat_amount`. This positive integer represents how much to charge in the smallest currency unit (e.g., 100 cents to charge $1.00 or 100 to charge ¥100, a zero-decimal currency). The amount value supports up to eight digits (e.g., a value of 99999999 for a USD charge of $999,999.99).\n  * `currency` Three-letter ISO currency code, in lowercase.\n"
    @type t :: %__MODULE__{amount: integer, currency: binary}
  )
end