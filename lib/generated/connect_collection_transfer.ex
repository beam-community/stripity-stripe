defmodule Stripe.ConnectCollectionTransfer do
  use Stripe.Entity
  @moduledoc ""
  (
    defstruct [:amount, :currency, :destination, :id, :livemode, :object]

    @typedoc "The `connect_collection_transfer` type.\n\n  * `amount` Amount transferred, in cents (or local equivalent).\n  * `currency` Three-letter [ISO currency code](https://www.iso.org/iso-4217-currency-codes.html), in lowercase. Must be a [supported currency](https://stripe.com/docs/currencies).\n  * `destination` ID of the account that funds are being collected for.\n  * `id` Unique identifier for the object.\n  * `livemode` If the object exists in live mode, the value is `true`. If the object exists in test mode, the value is `false`.\n  * `object` String representing the object's type. Objects of the same type share the same value.\n"
    @type t :: %__MODULE__{
            amount: integer,
            currency: binary,
            destination: binary | Stripe.Account.t(),
            id: binary,
            livemode: boolean,
            object: binary
          }
  )
end