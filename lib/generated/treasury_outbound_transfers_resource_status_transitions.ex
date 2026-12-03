defmodule Stripe.TreasuryOutboundTransfersResourceStatusTransitions do
  use Stripe.Entity
  @moduledoc ""
  (
    defstruct [:canceled_at, :failed_at, :posted_at, :returned_at]

    @typedoc "The `treasury_outbound_transfers_resource_status_transitions` type.\n\n  * `canceled_at` Timestamp describing when an OutboundTransfer changed status to `canceled`\n  * `failed_at` Timestamp describing when an OutboundTransfer changed status to `failed`\n  * `posted_at` Timestamp describing when an OutboundTransfer changed status to `posted`\n  * `returned_at` Timestamp describing when an OutboundTransfer changed status to `returned`\n"
    @type t :: %__MODULE__{
            canceled_at: integer | nil,
            failed_at: integer | nil,
            posted_at: integer | nil,
            returned_at: integer | nil
          }
  )
end