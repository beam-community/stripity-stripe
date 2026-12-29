defmodule Stripe.SourceTypeAchCreditTransfer do
  use Stripe.Entity
  @moduledoc nil
  (
    defstruct [
      :account_number,
      :bank_name,
      :fingerprint,
      :refund_account_holder_name,
      :refund_account_holder_type,
      :refund_routing_number,
      :routing_number,
      :swift_code
    ]

    @typedoc "The `source_type_ach_credit_transfer` type.\n\n  * `account_number` \n  * `bank_name` \n  * `fingerprint` \n  * `refund_account_holder_name` \n  * `refund_account_holder_type` \n  * `refund_routing_number` \n  * `routing_number` \n  * `swift_code` \n"
    @type t :: %__MODULE__{
            account_number: binary | nil,
            bank_name: binary | nil,
            fingerprint: binary | nil,
            refund_account_holder_name: binary | nil,
            refund_account_holder_type: binary | nil,
            refund_routing_number: binary | nil,
            routing_number: binary | nil,
            swift_code: binary | nil
          }
  )
end