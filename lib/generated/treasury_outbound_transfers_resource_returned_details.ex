defmodule Stripe.TreasuryOutboundTransfersResourceReturnedDetails do
  use Stripe.Entity
  @moduledoc ""
  (
    defstruct [:code, :network_details, :transaction]

    @typedoc "The `treasury_outbound_transfers_resource_returned_details` type.\n\n  * `code` Reason for the return.\n  * `network_details` Money movement network-specific details regarding the failure.\n  * `transaction` The Transaction associated with this object.\n"
    @type t :: %__MODULE__{
            code: binary,
            network_details: term | nil,
            transaction: binary | Stripe.Treasury.Transaction.t()
          }
  )
end