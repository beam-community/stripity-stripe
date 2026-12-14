defmodule Stripe.ConnectEmbeddedFinancialAccountFeatures do
  use Stripe.Entity
  @moduledoc ""
  (
    defstruct [
      :disable_stripe_user_authentication,
      :external_account_collection,
      :send_money,
      :transfer_balance
    ]

    @typedoc "The `connect_embedded_financial_account_features` type.\n\n  * `disable_stripe_user_authentication` Whether Stripe user authentication is disabled. This value can only be `true` for accounts where `controller.requirement_collection` is `application` for the account. The default value is the opposite of the `external_account_collection` value. For example, if you don't set `external_account_collection`, it defaults to `true` and `disable_stripe_user_authentication` defaults to `false`.\n  * `external_account_collection` Whether external account collection is enabled. This feature can only be `false` for accounts where you’re responsible for collecting updated information when requirements are due or change, like Custom accounts. The default value for this feature is `true`.\n  * `send_money` Whether to allow sending money.\n  * `transfer_balance` Whether to allow transferring balance.\n"
    @type t :: %__MODULE__{
            disable_stripe_user_authentication: boolean,
            external_account_collection: boolean,
            send_money: boolean,
            transfer_balance: boolean
          }
  )
end