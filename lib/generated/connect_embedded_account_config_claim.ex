defmodule Stripe.ConnectEmbeddedAccountConfigClaim do
  use Stripe.Entity
  @moduledoc ""
  (
    defstruct [:enabled, :features]

    @typedoc "The `connect_embedded_account_config_claim` type.\n\n  * `enabled` Whether the embedded component is enabled.\n  * `features` \n"
    @type t :: %__MODULE__{
            enabled: boolean,
            features: Stripe.ConnectEmbeddedAccountFeaturesClaim.t()
          }
  )
end