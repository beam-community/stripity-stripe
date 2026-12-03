defmodule Stripe.ConnectEmbeddedPayoutsConfig do
  use Stripe.Entity
  @moduledoc ""
  (
    defstruct [:enabled, :features]

    @typedoc "The `connect_embedded_payouts_config` type.\n\n  * `enabled` Whether the embedded component is enabled.\n  * `features` \n"
    @type t :: %__MODULE__{enabled: boolean, features: Stripe.ConnectEmbeddedPayoutsFeatures.t()}
  )
end