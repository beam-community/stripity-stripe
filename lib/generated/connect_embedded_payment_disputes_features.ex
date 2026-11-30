defmodule Stripe.ConnectEmbeddedPaymentDisputesFeatures do
  use Stripe.Entity
  @moduledoc ""
  (
    defstruct [
      :destination_on_behalf_of_charge_management,
      :dispute_management,
      :refund_management,
      :smart_disputes_management
    ]

    @typedoc "The `connect_embedded_payment_disputes_features` type.\n\n  * `destination_on_behalf_of_charge_management` Whether connected accounts can manage destination charges that are created on behalf of them. This is `false` by default.\n  * `dispute_management` Whether responding to disputes is enabled, including submitting evidence and accepting disputes. This is `true` by default.\n  * `refund_management` Whether sending refunds is enabled. This is `true` by default.\n  * `smart_disputes_management` Whether to allow connected accounts to submit disputes using Smart Disputes. Defaults to the value of `dispute_management`.\n"
    @type t :: %__MODULE__{
            destination_on_behalf_of_charge_management: boolean,
            dispute_management: boolean,
            refund_management: boolean,
            smart_disputes_management: boolean
          }
  )
end