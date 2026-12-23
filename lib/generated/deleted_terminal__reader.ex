defmodule Stripe.DeletedTerminal.Reader do
  use Stripe.Entity
  @moduledoc ""
  (
    defstruct [:deleted, :device_type, :id, :object, :serial_number]

    @typedoc "The `deleted_terminal.reader` type.\n\n  * `deleted` Always true for a deleted object\n  * `device_type` Device type of the reader.\n  * `id` Unique identifier for the object.\n  * `object` String representing the object's type. Objects of the same type share the same value.\n  * `serial_number` Serial number of the reader.\n"
    @type t :: %__MODULE__{
            deleted: boolean,
            device_type: binary,
            id: binary,
            object: binary,
            serial_number: binary
          }
  )
end