defmodule Stripe.PaymentIntentNextActionKlarnaDisplayQrCode do
  use Stripe.Entity
  @moduledoc ""
  (
    defstruct [:data, :expires_at, :image_url_png, :image_url_svg]

    @typedoc "The `payment_intent_next_action_klarna_display_qr_code` type.\n\n  * `data` The data being used to generate QR code\n  * `expires_at` The timestamp at which the QR code expires.\n  * `image_url_png` The image_url_png string used to render QR code\n  * `image_url_svg` The image_url_svg string used to render QR code\n"
    @type t :: %__MODULE__{
            data: binary,
            expires_at: integer | nil,
            image_url_png: binary,
            image_url_svg: binary
          }
  )
end