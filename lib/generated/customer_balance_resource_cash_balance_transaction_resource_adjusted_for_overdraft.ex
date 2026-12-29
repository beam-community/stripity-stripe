defmodule Stripe.CustomerBalanceResourceCashBalanceTransactionResourceAdjustedForOverdraft do
  use Stripe.Entity
  @moduledoc ""
  (
    defstruct [:balance_transaction, :linked_transaction]

    @typedoc "The `customer_balance_resource_cash_balance_transaction_resource_adjusted_for_overdraft` type.\n\n  * `balance_transaction` The [Balance Transaction](https://docs.stripe.com/api/balance_transactions/object) that corresponds to funds taken out of your Stripe balance.\n  * `linked_transaction` The [Cash Balance Transaction](https://docs.stripe.com/api/cash_balance_transactions/object) that brought the customer balance negative, triggering the clawback of funds.\n"
    @type t :: %__MODULE__{
            balance_transaction: binary | Stripe.BalanceTransaction.t(),
            linked_transaction: binary | Stripe.CustomerCashBalanceTransaction.t()
          }
  )
end