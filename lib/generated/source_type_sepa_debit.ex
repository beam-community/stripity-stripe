defmodule Stripe.SourceTypeSepaDebit do
  use Stripe.Entity
  @moduledoc nil
  (
    defstruct [
      :bank_code,
      :branch_code,
      :country,
      :fingerprint,
      :last4,
      :mandate_reference,
      :mandate_url
    ]

    @typedoc "The `source_type_sepa_debit` type.\n\n  * `bank_code` \n  * `branch_code` \n  * `country` \n  * `fingerprint` \n  * `last4` \n  * `mandate_reference` \n  * `mandate_url` \n"
    @type t :: %__MODULE__{
            bank_code: binary | nil,
            branch_code: binary | nil,
            country: binary | nil,
            fingerprint: binary | nil,
            last4: binary | nil,
            mandate_reference: binary | nil,
            mandate_url: binary | nil
          }
  )
end