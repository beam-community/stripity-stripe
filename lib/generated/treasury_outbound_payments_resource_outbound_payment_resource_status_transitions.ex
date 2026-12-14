defmodule Stripe.TreasuryOutboundPaymentsResourceOutboundPaymentResourceStatusTransitions do
  use Stripe.Entity
  @moduledoc ""
  (
    defstruct [:canceled_at, :failed_at, :posted_at, :returned_at]

    @typedoc "The `treasury_outbound_payments_resource_outbound_payment_resource_status_transitions` type.\n\n  * `canceled_at` Timestamp describing when an OutboundPayment changed status to `canceled`.\n  * `failed_at` Timestamp describing when an OutboundPayment changed status to `failed`.\n  * `posted_at` Timestamp describing when an OutboundPayment changed status to `posted`.\n  * `returned_at` Timestamp describing when an OutboundPayment changed status to `returned`.\n"
    @type t :: %__MODULE__{
            canceled_at: integer | nil,
            failed_at: integer | nil,
            posted_at: integer | nil,
            returned_at: integer | nil
          }
  )
end