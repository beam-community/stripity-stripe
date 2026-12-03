defmodule Stripe.PaymentLinksResourceCustomFieldsDropdownOption do
  use Stripe.Entity
  @moduledoc ""
  (
    defstruct [:label, :value]

    @typedoc "The `payment_links_resource_custom_fields_dropdown_option` type.\n\n  * `label` The label for the option, displayed to the customer. Up to 100 characters.\n  * `value` The value for this option, not displayed to the customer, used by your integration to reconcile the option selected by the customer. Must be unique to this option, alphanumeric, and up to 100 characters.\n"
    @type t :: %__MODULE__{label: binary, value: binary}
  )
end