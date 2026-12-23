defmodule Stripe.MandateUsBankAccount do
  use Stripe.Entity
  @moduledoc ""
  (
    defstruct [:collection_method]

    @typedoc "The `mandate_us_bank_account` type.\n\n  * `collection_method` Mandate collection method\n"
    @type t :: %__MODULE__{collection_method: binary}
  )
end