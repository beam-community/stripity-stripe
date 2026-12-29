defmodule Stripe.SourceTypeAuBecsDebit do
  use Stripe.Entity
  @moduledoc nil
  (
    defstruct [:bsb_number, :fingerprint, :last4]

    @typedoc "The `source_type_au_becs_debit` type.\n\n  * `bsb_number` \n  * `fingerprint` \n  * `last4` \n"
    @type t :: %__MODULE__{
            bsb_number: binary | nil,
            fingerprint: binary | nil,
            last4: binary | nil
          }
  )
end