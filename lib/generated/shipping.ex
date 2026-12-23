defmodule Stripe.Shipping do
  use Stripe.Entity
  @moduledoc ""
  (
    defstruct [:address, :carrier, :name, :phone, :tracking_number]

    @typedoc "The `shipping` type.\n\n  * `address` \n  * `carrier` The delivery service that shipped a physical product, such as Fedex, UPS, USPS, etc.\n  * `name` Recipient name.\n  * `phone` Recipient phone (including extension).\n  * `tracking_number` The tracking number for a physical product, obtained from the delivery service. If multiple tracking numbers were generated for this purchase, please separate them with commas.\n"
    @type t :: %__MODULE__{
            address: Stripe.Address.t(),
            carrier: binary | nil,
            name: binary,
            phone: binary | nil,
            tracking_number: binary | nil
          }
  )
end