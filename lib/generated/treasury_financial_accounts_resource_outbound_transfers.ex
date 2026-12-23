defmodule Stripe.TreasuryFinancialAccountsResourceOutboundTransfers do
  use Stripe.Entity
  @moduledoc "OutboundTransfers contains outbound transfers features for a FinancialAccount."
  (
    defstruct [:ach, :us_domestic_wire]

    @typedoc "The `treasury_financial_accounts_resource_outbound_transfers` type.\n\n  * `ach` \n  * `us_domestic_wire` \n"
    @type t :: %__MODULE__{
            ach: Stripe.TreasuryFinancialAccountsResourceOutboundAchToggleSettings.t(),
            us_domestic_wire: Stripe.TreasuryFinancialAccountsResourceToggleSettings.t()
          }
  )
end