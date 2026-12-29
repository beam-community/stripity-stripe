defmodule Stripe.MandateSepaDebit do
  use Stripe.Entity
  @moduledoc ""
  (
    defstruct [:reference, :url]

    @typedoc "The `mandate_sepa_debit` type.\n\n  * `reference` The unique reference of the mandate.\n  * `url` The URL of the mandate. This URL generally contains sensitive information about the customer and should be shared with them exclusively.\n"
    @type t :: %__MODULE__{reference: binary, url: binary}
  )
end