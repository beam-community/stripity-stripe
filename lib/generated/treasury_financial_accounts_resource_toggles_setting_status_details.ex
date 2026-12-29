defmodule Stripe.TreasuryFinancialAccountsResourceTogglesSettingStatusDetails do
  use Stripe.Entity
  @moduledoc "Additional details on the FinancialAccount Features information."
  (
    defstruct [:code, :resolution, :restriction]

    @typedoc "The `treasury_financial_accounts_resource_toggles_setting_status_details` type.\n\n  * `code` Represents the reason why the status is `pending` or `restricted`.\n  * `resolution` Represents what the user should do, if anything, to activate the Feature.\n  * `restriction` The `platform_restrictions` that are restricting this Feature.\n"
    @type t :: %__MODULE__{code: binary, resolution: binary | nil, restriction: binary}
  )
end