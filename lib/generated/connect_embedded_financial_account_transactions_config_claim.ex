defmodule Stripe.ConnectEmbeddedFinancialAccountTransactionsConfigClaim do
  use Stripe.Entity
  @moduledoc ""
  (
    defstruct [:enabled, :features]

    @typedoc "The `connect_embedded_financial_account_transactions_config_claim` type.\n\n  * `enabled` Whether the embedded component is enabled.\n  * `features` \n"
    @type t :: %__MODULE__{
            enabled: boolean,
            features: Stripe.ConnectEmbeddedFinancialAccountTransactionsFeatures.t()
          }
  )
end