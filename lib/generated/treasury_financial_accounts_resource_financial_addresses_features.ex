defmodule Stripe.TreasuryFinancialAccountsResourceFinancialAddressesFeatures do
  use Stripe.Entity
  @moduledoc "Settings related to Financial Addresses features on a Financial Account"
  (
    defstruct [:aba]

    @typedoc "The `treasury_financial_accounts_resource_financial_addresses_features` type.\n\n  * `aba` \n"
    @type t :: %__MODULE__{aba: Stripe.TreasuryFinancialAccountsResourceAbaToggleSettings.t()}
  )
end