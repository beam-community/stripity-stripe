defmodule Stripe.PaymentPagesCheckoutSessionShippingAddressCollection do
  use Stripe.Entity
  @moduledoc ""
  (
    defstruct [:allowed_countries]

    @typedoc "The `payment_pages_checkout_session_shipping_address_collection` type.\n\n  * `allowed_countries` An array of two-letter ISO country codes representing which countries Checkout should provide as options for\nshipping locations. Unsupported country codes: `AS, CX, CC, CU, HM, IR, KP, MH, FM, NF, MP, PW, SY, UM, VI`.\n"
    @type t :: %__MODULE__{allowed_countries: term}
  )
end