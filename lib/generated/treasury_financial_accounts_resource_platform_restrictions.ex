defmodule Stripe.TreasuryFinancialAccountsResourcePlatformRestrictions do
  use Stripe.Entity
  @moduledoc "Restrictions that a Connect Platform has placed on this FinancialAccount."
  (
    defstruct [:inbound_flows, :outbound_flows]

    @typedoc "The `treasury_financial_accounts_resource_platform_restrictions` type.\n\n  * `inbound_flows` Restricts all inbound money movement.\n  * `outbound_flows` Restricts all outbound money movement.\n"
    @type t :: %__MODULE__{inbound_flows: binary | nil, outbound_flows: binary | nil}
  )
end