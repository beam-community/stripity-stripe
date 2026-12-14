defmodule Stripe.DeletedBankAccount do
  use Stripe.Entity
  @moduledoc ""
  (
    defstruct [:currency, :deleted, :id, :object]

    @typedoc "The `deleted_bank_account` type.\n\n  * `currency` Three-letter [ISO code for the currency](https://stripe.com/docs/payouts) paid out to the bank account.\n  * `deleted` Always true for a deleted object\n  * `id` Unique identifier for the object.\n  * `object` String representing the object's type. Objects of the same type share the same value.\n"
    @type t :: %__MODULE__{currency: binary | nil, deleted: boolean, id: binary, object: binary}
  )
end