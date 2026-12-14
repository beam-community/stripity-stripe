defmodule Stripe.PaymentIntentNextActionPaynowDisplayQrCode do
  use Stripe.Entity
  @moduledoc ""
  (
    defstruct [:data, :hosted_instructions_url, :image_url_png, :image_url_svg]

    @typedoc "The `payment_intent_next_action_paynow_display_qr_code` type.\n\n  * `data` The raw data string used to generate QR code, it should be used together with QR code library.\n  * `hosted_instructions_url` The URL to the hosted PayNow instructions page, which allows customers to view the PayNow QR code.\n  * `image_url_png` The image_url_png string used to render QR code\n  * `image_url_svg` The image_url_svg string used to render QR code\n"
    @type t :: %__MODULE__{
            data: binary,
            hosted_instructions_url: binary | nil,
            image_url_png: binary,
            image_url_svg: binary
          }
  )
end