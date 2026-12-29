defmodule Stripe.PaymentIntentNextActionWechatPayDisplayQrCode do
  use Stripe.Entity
  @moduledoc ""
  (
    defstruct [:data, :hosted_instructions_url, :image_data_url, :image_url_png, :image_url_svg]

    @typedoc "The `payment_intent_next_action_wechat_pay_display_qr_code` type.\n\n  * `data` The data being used to generate QR code\n  * `hosted_instructions_url` The URL to the hosted WeChat Pay instructions page, which allows customers to view the WeChat Pay QR code.\n  * `image_data_url` The base64 image data for a pre-generated QR code\n  * `image_url_png` The image_url_png string used to render QR code\n  * `image_url_svg` The image_url_svg string used to render QR code\n"
    @type t :: %__MODULE__{
            data: binary,
            hosted_instructions_url: binary,
            image_data_url: binary,
            image_url_png: binary,
            image_url_svg: binary
          }
  )
end