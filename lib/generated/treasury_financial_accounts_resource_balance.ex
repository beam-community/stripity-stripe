defmodule Stripe.TreasuryFinancialAccountsResourceBalance do
  use Stripe.Entity
  @moduledoc "Balance information for the FinancialAccount"
  (
    defstruct [:cash, :inbound_pending, :outbound_pending]

    @typedoc "The `treasury_financial_accounts_resource_balance` type.\n\n  * `cash` Funds the user can spend right now.\n  * `inbound_pending` Funds not spendable yet, but will become available at a later time.\n  * `outbound_pending` Funds in the account, but not spendable because they are being held for pending outbound flows.\n"
    @type t :: %__MODULE__{cash: term, inbound_pending: term, outbound_pending: term}
  )
end