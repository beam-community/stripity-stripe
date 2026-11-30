defmodule Stripe.ConnectEmbeddedInstantPayoutsPromotionFeatures do
  use Stripe.Entity
  @moduledoc ""
  (
    defstruct [
      :disable_stripe_user_authentication,
      :external_account_collection,
      :instant_payouts
    ]

    @typedoc "The `connect_embedded_instant_payouts_promotion_features` type.\n\n  * `disable_stripe_user_authentication` Whether Stripe user authentication is disabled. This value can only be `true` for accounts where `controller.requirement_collection` is `application` for the account. The default value is the opposite of the `external_account_collection` value. For example, if you don't set `external_account_collection`, it defaults to `true` and `disable_stripe_user_authentication` defaults to `false`.\n  * `external_account_collection` Whether external account collection is enabled. This feature can only be `false` for accounts where you’re responsible for collecting updated information when requirements are due or change, like Custom accounts. The default value for this feature is `true`.\n  * `instant_payouts` Whether to allow creation of instant payouts. The default value is `enabled` when Stripe is responsible for negative account balances, and `use_dashboard_rules` otherwise.\n"
    @type t :: %__MODULE__{
            disable_stripe_user_authentication: boolean,
            external_account_collection: boolean,
            instant_payouts: boolean
          }
  )
end