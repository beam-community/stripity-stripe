defmodule Stripe.ConnectEmbeddedPaymentMethodSettingsConfigClaim do
  use Stripe.Entity
  @moduledoc ""
  (
    defstruct [:enabled, :features]

    @typedoc "The `connect_embedded_payment_method_settings_config_claim` type.\n\n  * `enabled` Whether the embedded component is enabled.\n  * `features` \n"
    @type t :: %__MODULE__{
            enabled: boolean,
            features: Stripe.ConnectEmbeddedPaymentMethodSettingsFeatures.t()
          }
  )
end