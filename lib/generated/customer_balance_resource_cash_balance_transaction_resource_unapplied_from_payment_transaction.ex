defmodule Stripe.CustomerBalanceResourceCashBalanceTransactionResourceUnappliedFromPaymentTransaction do
  use Stripe.Entity
  @moduledoc ""
  (
    defstruct [:payment_intent]

    @typedoc "The `customer_balance_resource_cash_balance_transaction_resource_unapplied_from_payment_transaction` type.\n\n  * `payment_intent` The [Payment Intent](https://docs.stripe.com/api/payment_intents/object) that funds were unapplied from.\n"
    @type t :: %__MODULE__{payment_intent: binary | Stripe.PaymentIntent.t()}
  )
end