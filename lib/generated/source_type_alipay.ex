defmodule Stripe.SourceTypeAlipay do
  use Stripe.Entity
  @moduledoc nil
  (
    defstruct [:data_string, :native_url, :statement_descriptor]

    @typedoc "The `source_type_alipay` type.\n\n  * `data_string` \n  * `native_url` \n  * `statement_descriptor` \n"
    @type t :: %__MODULE__{
            data_string: binary | nil,
            native_url: binary | nil,
            statement_descriptor: binary | nil
          }
  )
end