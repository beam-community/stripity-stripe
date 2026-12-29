defmodule Stripe.SourceTypeSofort do
  use Stripe.Entity
  @moduledoc nil
  (
    defstruct [
      :bank_code,
      :bank_name,
      :bic,
      :country,
      :iban_last4,
      :preferred_language,
      :statement_descriptor
    ]

    @typedoc "The `source_type_sofort` type.\n\n  * `bank_code` \n  * `bank_name` \n  * `bic` \n  * `country` \n  * `iban_last4` \n  * `preferred_language` \n  * `statement_descriptor` \n"
    @type t :: %__MODULE__{
            bank_code: binary | nil,
            bank_name: binary | nil,
            bic: binary | nil,
            country: binary | nil,
            iban_last4: binary | nil,
            preferred_language: binary | nil,
            statement_descriptor: binary | nil
          }
  )
end