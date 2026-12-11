defmodule Stripe.TreasuryFinancialAccountsResourceInboundTransfers do
  use Stripe.Entity
  @moduledoc "InboundTransfers contains inbound transfers features for a FinancialAccount."
  (
    defstruct [:ach]
    @typedoc "The `treasury_financial_accounts_resource_inbound_transfers` type.\n\n  * `ach` \n"
    @type t :: %__MODULE__{
            ach: Stripe.TreasuryFinancialAccountsResourceInboundAchToggleSettings.t()
          }
  )
end