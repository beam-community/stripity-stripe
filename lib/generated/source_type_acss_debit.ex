defmodule Stripe.SourceTypeAcssDebit do
  use Stripe.Entity
  @moduledoc nil
  (
    defstruct [
      :bank_address_city,
      :bank_address_line_1,
      :bank_address_line_2,
      :bank_address_postal_code,
      :bank_name,
      :category,
      :country,
      :fingerprint,
      :last4,
      :routing_number
    ]

    @typedoc "The `source_type_acss_debit` type.\n\n  * `bank_address_city` \n  * `bank_address_line_1` \n  * `bank_address_line_2` \n  * `bank_address_postal_code` \n  * `bank_name` \n  * `category` \n  * `country` \n  * `fingerprint` \n  * `last4` \n  * `routing_number` \n"
    @type t :: %__MODULE__{
            bank_address_city: binary | nil,
            bank_address_line_1: binary | nil,
            bank_address_line_2: binary | nil,
            bank_address_postal_code: binary | nil,
            bank_name: binary | nil,
            category: binary | nil,
            country: binary | nil,
            fingerprint: binary | nil,
            last4: binary | nil,
            routing_number: binary | nil
          }
  )
end