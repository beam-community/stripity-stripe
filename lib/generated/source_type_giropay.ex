defmodule Stripe.SourceTypeGiropay do
  use Stripe.Entity
  @moduledoc nil
  (
    defstruct [:bank_code, :bank_name, :bic, :statement_descriptor]

    @typedoc "The `source_type_giropay` type.\n\n  * `bank_code` \n  * `bank_name` \n  * `bic` \n  * `statement_descriptor` \n"
    @type t :: %__MODULE__{
            bank_code: binary | nil,
            bank_name: binary | nil,
            bic: binary | nil,
            statement_descriptor: binary | nil
          }
  )
end