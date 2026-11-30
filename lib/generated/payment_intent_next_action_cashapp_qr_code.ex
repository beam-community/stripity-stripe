defmodule Stripe.PaymentIntentNextActionCashappQrCode do
  use Stripe.Entity
  @moduledoc ""
  (
    defstruct [:expires_at, :image_url_png, :image_url_svg]

    @typedoc "The `payment_intent_next_action_cashapp_qr_code` type.\n\n  * `expires_at` The date (unix timestamp) when the QR code expires.\n  * `image_url_png` The image_url_png string used to render QR code\n  * `image_url_svg` The image_url_svg string used to render QR code\n"
    @type t :: %__MODULE__{expires_at: integer, image_url_png: binary, image_url_svg: binary}
  )
end