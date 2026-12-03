defmodule Stripe.PaymentIntentNextActionSwishHandleRedirectOrDisplayQrCode do
  use Stripe.Entity
  @moduledoc ""
  (
    defstruct [:hosted_instructions_url, :mobile_auth_url, :qr_code]

    @typedoc "The `payment_intent_next_action_swish_handle_redirect_or_display_qr_code` type.\n\n  * `hosted_instructions_url` The URL to the hosted Swish instructions page, which allows customers to view the QR code.\n  * `mobile_auth_url` The url for mobile redirect based auth (for internal use only and not typically available in standard API requests).\n  * `qr_code` \n"
    @type t :: %__MODULE__{
            hosted_instructions_url: binary,
            mobile_auth_url: binary,
            qr_code: Stripe.PaymentIntentNextActionSwishQrCode.t()
          }
  )
end