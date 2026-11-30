defmodule Stripe.TreasuryFinancialAccountsResourceInboundAchToggleSettings do
  use Stripe.Entity
  @moduledoc "Toggle settings for enabling/disabling an inbound ACH specific feature"
  (
    defstruct [:requested, :status, :status_details]

    @typedoc "The `treasury_financial_accounts_resource_inbound_ach_toggle_settings` type.\n\n  * `requested` Whether the FinancialAccount should have the Feature.\n  * `status` Whether the Feature is operational.\n  * `status_details` Additional details; includes at least one entry when the status is not `active`.\n"
    @type t :: %__MODULE__{requested: boolean, status: binary, status_details: term}
  )
end