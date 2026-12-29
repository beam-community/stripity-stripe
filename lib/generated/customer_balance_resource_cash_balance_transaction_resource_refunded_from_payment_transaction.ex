defmodule Stripe.CustomerBalanceResourceCashBalanceTransactionResourceRefundedFromPaymentTransaction do
  use Stripe.Entity
  @moduledoc ""
  (
    defstruct [:refund]

    @typedoc "The `customer_balance_resource_cash_balance_transaction_resource_refunded_from_payment_transaction` type.\n\n  * `refund` The [Refund](https://docs.stripe.com/api/refunds/object) that moved these funds into the customer's cash balance.\n"
    @type t :: %__MODULE__{refund: binary | Stripe.Refund.t()}
  )
end