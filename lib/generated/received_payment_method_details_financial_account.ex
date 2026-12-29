defmodule Stripe.ReceivedPaymentMethodDetailsFinancialAccount do
  use Stripe.Entity
  @moduledoc ""
  (
    defstruct [:id, :network]

    @typedoc "The `received_payment_method_details_financial_account` type.\n\n  * `id` The FinancialAccount ID.\n  * `network` The rails the ReceivedCredit was sent over. A FinancialAccount can only send funds over `stripe`.\n"
    @type t :: %__MODULE__{id: binary, network: binary}
  )
end