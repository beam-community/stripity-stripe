defmodule Stripe.PaymentIntentNextActionWechatPayRedirectToIosApp do
  use Stripe.Entity
  @moduledoc ""
  (
    defstruct [:native_url]

    @typedoc "The `payment_intent_next_action_wechat_pay_redirect_to_ios_app` type.\n\n  * `native_url` An universal link that redirect to WeChat Pay app\n"
    @type t :: %__MODULE__{native_url: binary}
  )
end