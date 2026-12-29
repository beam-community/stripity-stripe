defmodule Stripe.TreasuryFinancialAccountsResourceOutboundPayments do
  use Stripe.Entity
  @moduledoc "Settings related to Outbound Payments features on a Financial Account"
  (
    defstruct [:ach, :us_domestic_wire]

    @typedoc "The `treasury_financial_accounts_resource_outbound_payments` type.\n\n  * `ach` \n  * `us_domestic_wire` \n"
    @type t :: %__MODULE__{
            ach: Stripe.TreasuryFinancialAccountsResourceOutboundAchToggleSettings.t(),
            us_domestic_wire: Stripe.TreasuryFinancialAccountsResourceToggleSettings.t()
          }
  )
end