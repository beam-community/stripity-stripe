defmodule Stripe.PaymentMethodCustom do
  use Stripe.Entity
  @moduledoc ""
  (
    defstruct [:display_name, :logo, :type]

    @typedoc "The `payment_method_custom` type.\n\n  * `display_name` Display name of the Dashboard-only CustomPaymentMethodType.\n  * `logo` Contains information about the Dashboard-only CustomPaymentMethodType logo.\n  * `type` ID of the Dashboard-only CustomPaymentMethodType. Not expandable.\n"
    @type t :: %__MODULE__{display_name: binary | nil, logo: term | nil, type: binary}
  )
end