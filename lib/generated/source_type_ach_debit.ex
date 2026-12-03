defmodule Stripe.SourceTypeAchDebit do
  use Stripe.Entity
  @moduledoc nil
  (
    defstruct [:bank_name, :country, :fingerprint, :last4, :routing_number, :type]

    @typedoc "The `source_type_ach_debit` type.\n\n  * `bank_name` \n  * `country` \n  * `fingerprint` \n  * `last4` \n  * `routing_number` \n  * `type` \n"
    @type t :: %__MODULE__{
            bank_name: binary | nil,
            country: binary | nil,
            fingerprint: binary | nil,
            last4: binary | nil,
            routing_number: binary | nil,
            type: binary | nil
          }
  )
end