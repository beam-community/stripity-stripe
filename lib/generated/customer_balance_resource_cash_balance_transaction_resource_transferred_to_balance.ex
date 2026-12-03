defmodule Stripe.CustomerBalanceResourceCashBalanceTransactionResourceTransferredToBalance do
  use Stripe.Entity
  @moduledoc ""
  (
    defstruct [:balance_transaction]

    @typedoc "The `customer_balance_resource_cash_balance_transaction_resource_transferred_to_balance` type.\n\n  * `balance_transaction` The [Balance Transaction](https://docs.stripe.com/api/balance_transactions/object) that corresponds to funds transferred to your Stripe balance.\n"
    @type t :: %__MODULE__{balance_transaction: binary | Stripe.BalanceTransaction.t()}
  )
end