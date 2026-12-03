defmodule Stripe.ConnectEmbeddedInstantPayoutsPromotionConfig do
  use Stripe.Entity
  @moduledoc ""
  (
    defstruct [:enabled, :features]

    @typedoc "The `connect_embedded_instant_payouts_promotion_config` type.\n\n  * `enabled` Whether the embedded component is enabled.\n  * `features` \n"
    @type t :: %__MODULE__{
            enabled: boolean,
            features: Stripe.ConnectEmbeddedInstantPayoutsPromotionFeatures.t()
          }
  )
end