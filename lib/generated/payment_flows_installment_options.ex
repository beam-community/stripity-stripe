defmodule Stripe.PaymentFlowsInstallmentOptions do
  use Stripe.Entity
  @moduledoc ""
  (
    defstruct [:enabled, :plan]
    @typedoc "The `payment_flows_installment_options` type.\n\n  * `enabled` \n  * `plan` \n"
    @type t :: %__MODULE__{enabled: boolean, plan: term}
  )
end