defmodule Stripe.PaymentPagesCheckoutSessionPermissions do
  use Stripe.Entity
  @moduledoc ""
  (
    defstruct [:update_shipping_details]

    @typedoc "The `payment_pages_checkout_session_permissions` type.\n\n  * `update_shipping_details` Determines which entity is allowed to update the shipping details.\n\nDefault is `client_only`. Stripe Checkout client will automatically update the shipping details. If set to `server_only`, only your server is allowed to update the shipping details.\n\nThis parameter is only supported when `ui_mode=elements`.\n"
    @type t :: %__MODULE__{update_shipping_details: binary | nil}
  )
end