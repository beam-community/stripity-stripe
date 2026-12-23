defmodule Stripe.Application do
  use Stripe.Entity
  @moduledoc ""
  (
    defstruct [:id, :name, :object]

    @typedoc "The `application` type.\n\n  * `id` Unique identifier for the object.\n  * `name` The name of the application.\n  * `object` String representing the object's type. Objects of the same type share the same value.\n"
    @type t :: %__MODULE__{id: binary, name: binary | nil, object: binary}
  )
end