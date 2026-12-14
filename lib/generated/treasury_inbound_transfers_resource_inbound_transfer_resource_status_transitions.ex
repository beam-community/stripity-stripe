defmodule Stripe.TreasuryInboundTransfersResourceInboundTransferResourceStatusTransitions do
  use Stripe.Entity
  @moduledoc ""
  (
    defstruct [:canceled_at, :failed_at, :succeeded_at]

    @typedoc "The `treasury_inbound_transfers_resource_inbound_transfer_resource_status_transitions` type.\n\n  * `canceled_at` Timestamp describing when an InboundTransfer changed status to `canceled`.\n  * `failed_at` Timestamp describing when an InboundTransfer changed status to `failed`.\n  * `succeeded_at` Timestamp describing when an InboundTransfer changed status to `succeeded`.\n"
    @type t :: %__MODULE__{
            canceled_at: integer | nil,
            failed_at: integer | nil,
            succeeded_at: integer | nil
          }
  )
end