defmodule Stripe.PaymentIntentNextActionPromptpayDisplayQrCode do
  use Stripe.Entity
  @moduledoc ""
  (
    defstruct [:data, :hosted_instructions_url, :image_url_png, :image_url_svg]

    @typedoc "The `payment_intent_next_action_promptpay_display_qr_code` type.\n\n  * `data` The raw data string used to generate QR code, it should be used together with QR code library.\n  * `hosted_instructions_url` The URL to the hosted PromptPay instructions page, which allows customers to view the PromptPay QR code.\n  * `image_url_png` The PNG path used to render the QR code, can be used as the source in an HTML img tag\n  * `image_url_svg` The SVG path used to render the QR code, can be used as the source in an HTML img tag\n"
    @type t :: %__MODULE__{
            data: binary,
            hosted_instructions_url: binary,
            image_url_png: binary,
            image_url_svg: binary
          }
  )
end