defmodule Stripe.ConnectEmbeddedPaymentMethodSettingsFeatures do
  use Stripe.Entity
  @moduledoc ""
  (
    defstruct [:disable_stripe_user_authentication]

    @typedoc "The `connect_embedded_payment_method_settings_features` type.\n\n  * `disable_stripe_user_authentication` Whether Stripe user authentication is disabled. This value can only be `true` for accounts where `controller.requirement_collection` is `application` for the account. This is `false` by default.\n"
    @type t :: %__MODULE__{disable_stripe_user_authentication: boolean}
  )
end