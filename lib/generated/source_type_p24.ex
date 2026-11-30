defmodule Stripe.SourceTypeP24 do
  use Stripe.Entity
  @moduledoc nil
  (
    defstruct [:reference]
    @typedoc "The `source_type_p24` type.\n\n  * `reference` \n"
    @type t :: %__MODULE__{reference: binary | nil}
  )
end