defmodule Stripe.SourceTypeIdeal do
  use Stripe.Entity
  @moduledoc nil
  (
    defstruct [:bank, :bic, :iban_last4, :statement_descriptor]

    @typedoc "The `source_type_ideal` type.\n\n  * `bank` \n  * `bic` \n  * `iban_last4` \n  * `statement_descriptor` \n"
    @type t :: %__MODULE__{
            bank: binary | nil,
            bic: binary | nil,
            iban_last4: binary | nil,
            statement_descriptor: binary | nil
          }
  )
end