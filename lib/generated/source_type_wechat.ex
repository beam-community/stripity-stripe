defmodule Stripe.SourceTypeWechat do
  use Stripe.Entity
  @moduledoc nil
  (
    defstruct [:prepay_id, :qr_code_url, :statement_descriptor]

    @typedoc "The `source_type_wechat` type.\n\n  * `prepay_id` \n  * `qr_code_url` \n  * `statement_descriptor` \n"
    @type t :: %__MODULE__{
            prepay_id: binary,
            qr_code_url: binary | nil,
            statement_descriptor: binary
          }
  )
end