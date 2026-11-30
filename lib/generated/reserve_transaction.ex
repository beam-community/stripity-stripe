defmodule Stripe.ReserveTransaction do
  use Stripe.Entity
  @moduledoc ""
  (
    defstruct [:amount, :currency, :description, :id, :object]

    @typedoc "The `reserve_transaction` type.\n\n  * `amount` \n  * `currency` Three-letter [ISO currency code](https://www.iso.org/iso-4217-currency-codes.html), in lowercase. Must be a [supported currency](https://stripe.com/docs/currencies).\n  * `description` An arbitrary string attached to the object. Often useful for displaying to users.\n  * `id` Unique identifier for the object.\n  * `object` String representing the object's type. Objects of the same type share the same value.\n"
    @type t :: %__MODULE__{
            amount: integer,
            currency: binary,
            description: binary | nil,
            id: binary,
            object: binary
          }
  )
end