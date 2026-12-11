defmodule Stripe.DeletedApplication do
  use Stripe.Entity
  @moduledoc ""
  (
    defstruct [:deleted, :id, :name, :object]

    @typedoc "The `deleted_application` type.\n\n  * `deleted` Always true for a deleted object\n  * `id` Unique identifier for the object.\n  * `name` The name of the application.\n  * `object` String representing the object's type. Objects of the same type share the same value.\n"
    @type t :: %__MODULE__{deleted: boolean, id: binary, name: binary | nil, object: binary}
  )
end