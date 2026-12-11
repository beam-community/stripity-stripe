defmodule Stripe.ConnectEmbeddedIssuingCardsListFeatures do
  use Stripe.Entity
  @moduledoc ""
  (
    defstruct [
      :card_management,
      :card_spend_dispute_management,
      :cardholder_management,
      :disable_stripe_user_authentication,
      :spend_control_management
    ]

    @typedoc "The `connect_embedded_issuing_cards_list_features` type.\n\n  * `card_management` Whether to allow card management features.\n  * `card_spend_dispute_management` Whether to allow card spend dispute management features.\n  * `cardholder_management` Whether to allow cardholder management features.\n  * `disable_stripe_user_authentication` Whether Stripe user authentication is disabled. This value can only be `true` for accounts where `controller.requirement_collection` is `application` for the account. The default value is the opposite of the `external_account_collection` value. For example, if you don't set `external_account_collection`, it defaults to `true` and `disable_stripe_user_authentication` defaults to `false`.\n  * `spend_control_management` Whether to allow spend control management features.\n"
    @type t :: %__MODULE__{
            card_management: boolean,
            card_spend_dispute_management: boolean,
            cardholder_management: boolean,
            disable_stripe_user_authentication: boolean,
            spend_control_management: boolean
          }
  )
end