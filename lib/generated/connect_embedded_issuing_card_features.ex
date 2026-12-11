defmodule Stripe.ConnectEmbeddedIssuingCardFeatures do
  use Stripe.Entity
  @moduledoc ""
  (
    defstruct [
      :card_management,
      :card_spend_dispute_management,
      :cardholder_management,
      :spend_control_management
    ]

    @typedoc "The `connect_embedded_issuing_card_features` type.\n\n  * `card_management` Whether to allow card management features.\n  * `card_spend_dispute_management` Whether to allow card spend dispute management features.\n  * `cardholder_management` Whether to allow cardholder management features.\n  * `spend_control_management` Whether to allow spend control management features.\n"
    @type t :: %__MODULE__{
            card_management: boolean,
            card_spend_dispute_management: boolean,
            cardholder_management: boolean,
            spend_control_management: boolean
          }
  )
end