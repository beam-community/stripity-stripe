defmodule Stripe.PaymentIntentNextActionCashappHandleRedirectOrDisplayQrCode do
  use Stripe.Entity
  @moduledoc ""
  (
    defstruct [:hosted_instructions_url, :mobile_auth_url, :qr_code]

    @typedoc "The `payment_intent_next_action_cashapp_handle_redirect_or_display_qr_code` type.\n\n  * `hosted_instructions_url` The URL to the hosted Cash App Pay instructions page, which allows customers to view the QR code, and supports QR code refreshing on expiration.\n  * `mobile_auth_url` The url for mobile redirect based auth\n  * `qr_code` \n"
    @type t :: %__MODULE__{
            hosted_instructions_url: binary,
            mobile_auth_url: binary,
            qr_code: Stripe.PaymentIntentNextActionCashappQrCode.t()
          }
  )
end