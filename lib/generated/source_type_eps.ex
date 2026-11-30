defmodule Stripe.SourceTypeEps do
  use Stripe.Entity
  @moduledoc nil
  (
    defstruct [:reference, :statement_descriptor]
    @typedoc "The `source_type_eps` type.\n\n  * `reference` \n  * `statement_descriptor` \n"
    @type t :: %__MODULE__{reference: binary | nil, statement_descriptor: binary | nil}
  )
end