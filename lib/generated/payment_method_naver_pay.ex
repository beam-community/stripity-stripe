defmodule Stripe.PaymentMethodNaverPay do
  use Stripe.Entity
  @moduledoc ""
  (
    defstruct [:buyer_id, :funding]

    @typedoc "The `payment_method_naver_pay` type.\n\n  * `buyer_id` Uniquely identifies this particular Naver Pay account. You can use this attribute to check whether two Naver Pay accounts are the same.\n  * `funding` Whether to fund this transaction with Naver Pay points or a card.\n"
    @type t :: %__MODULE__{buyer_id: binary | nil, funding: binary}
  )
end