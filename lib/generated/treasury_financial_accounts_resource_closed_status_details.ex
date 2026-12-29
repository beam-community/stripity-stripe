defmodule Stripe.TreasuryFinancialAccountsResourceClosedStatusDetails do
  use Stripe.Entity
  @moduledoc ""
  (
    defstruct [:reasons]

    @typedoc "The `treasury_financial_accounts_resource_closed_status_details` type.\n\n  * `reasons` The array that contains reasons for a FinancialAccount closure.\n"
    @type t :: %__MODULE__{reasons: term}
  )
end