defmodule Stripe.PaymentIntentNextActionPixDisplayQrCode do
  use Stripe.Entity
  @moduledoc ""
  (
    defstruct [:data, :expires_at, :hosted_instructions_url, :image_url_png, :image_url_svg]

    @typedoc "The `payment_intent_next_action_pix_display_qr_code` type.\n\n  * `data` The raw data string used to generate QR code, it should be used together with QR code library.\n  * `expires_at` The date (unix timestamp) when the PIX expires.\n  * `hosted_instructions_url` The URL to the hosted pix instructions page, which allows customers to view the pix QR code.\n  * `image_url_png` The image_url_png string used to render png QR code\n  * `image_url_svg` The image_url_svg string used to render svg QR code\n"
    @type t :: %__MODULE__{
            data: binary,
            expires_at: integer,
            hosted_instructions_url: binary,
            image_url_png: binary,
            image_url_svg: binary
          }
  )
end