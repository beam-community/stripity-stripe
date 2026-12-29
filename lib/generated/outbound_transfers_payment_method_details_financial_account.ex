defmodule Stripe.OutboundTransfersPaymentMethodDetailsFinancialAccount do
  use Stripe.Entity
  @moduledoc ""
  (
    defstruct [:id, :network]

    @typedoc "The `outbound_transfers_payment_method_details_financial_account` type.\n\n  * `id` Token of the FinancialAccount.\n  * `network` The rails used to send funds.\n"
    @type t :: %__MODULE__{id: binary, network: binary}
  )
end