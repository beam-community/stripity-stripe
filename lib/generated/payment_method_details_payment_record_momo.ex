defmodule Stripe.PaymentMethodDetailsPaymentRecordMomo do
  use Stripe.Entity
  @moduledoc ""
  (
    defstruct [:fingerprint, :mandate]

    @typedoc "The `payment_method_details_payment_record_momo` type.\n\n  * `fingerprint` Uniquely identifies this particular MoMo account. You can use this attribute to check whether two MoMo accounts are the same.\n  * `mandate` ID of the multi-use Mandate created by, or used to make, this MoMo payment.\n"
    @type t :: %__MODULE__{fingerprint: binary | nil, mandate: binary}
  )
end