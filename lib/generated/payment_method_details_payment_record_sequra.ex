defmodule Stripe.PaymentMethodDetailsPaymentRecordSequra do
  use Stripe.Entity
  @moduledoc ""
  (
    defstruct [:transaction_id]

    @typedoc "The `payment_method_details_payment_record_sequra` type.\n\n  * `transaction_id` The SeQura transaction ID associated with this payment.\n"
    @type t :: %__MODULE__{transaction_id: binary | nil}
  )
end