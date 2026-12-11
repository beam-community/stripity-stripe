defmodule Stripe.TreasuryFinancialAccountsResourceStatusDetails do
  use Stripe.Entity
  @moduledoc ""
  (
    defstruct [:closed]

    @typedoc "The `treasury_financial_accounts_resource_status_details` type.\n\n  * `closed` Details related to the closure of this FinancialAccount\n"
    @type t :: %__MODULE__{
            closed: Stripe.TreasuryFinancialAccountsResourceClosedStatusDetails.t() | nil
          }
  )
end