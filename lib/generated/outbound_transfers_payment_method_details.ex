defmodule Stripe.OutboundTransfersPaymentMethodDetails do
  use Stripe.Entity
  @moduledoc ""
  (
    defstruct [:billing_details, :financial_account, :type, :us_bank_account]

    @typedoc "The `outbound_transfers_payment_method_details` type.\n\n  * `billing_details` \n  * `financial_account` \n  * `type` The type of the payment method used in the OutboundTransfer.\n  * `us_bank_account` \n"
    @type t :: %__MODULE__{
            billing_details: Stripe.TreasurySharedResourceBillingDetails.t(),
            financial_account: Stripe.OutboundTransfersPaymentMethodDetailsFinancialAccount.t(),
            type: binary,
            us_bank_account: Stripe.OutboundTransfersPaymentMethodDetailsUsBankAccount.t()
          }
  )
end