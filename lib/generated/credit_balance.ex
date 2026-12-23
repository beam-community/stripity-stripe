defmodule Stripe.CreditBalance do
  use Stripe.Entity
  @moduledoc ""
  (
    defstruct [:available_balance, :ledger_balance]
    @typedoc "The `credit_balance` type.\n\n  * `available_balance` \n  * `ledger_balance` \n"
    @type t :: %__MODULE__{available_balance: term, ledger_balance: term}
  )
end