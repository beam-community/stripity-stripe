defmodule Stripe.PaymentIntentNextActionUpiHandleRedirectOrDisplayQrCode do
  use Stripe.Entity
  @moduledoc ""
  (
    defstruct [:hosted_instructions_url, :qr_code]

    @typedoc "The `payment_intent_next_action_upi_handle_redirect_or_display_qr_code` type.\n\n  * `hosted_instructions_url` The URL to the hosted UPI instructions page, which allows customers to view the QR code.\n  * `qr_code` \n"
    @type t :: %__MODULE__{
            hosted_instructions_url: binary,
            qr_code: Stripe.PaymentIntentNextActionUpiqrCode.t()
          }
  )
end