defmodule Stripe.PaymentIntentNextActionWechatPayRedirectToAndroidApp do
  use Stripe.Entity
  @moduledoc ""
  (
    defstruct [:app_id, :nonce_str, :package, :partner_id, :prepay_id, :sign, :timestamp]

    @typedoc "The `payment_intent_next_action_wechat_pay_redirect_to_android_app` type.\n\n  * `app_id` app_id is the APP ID registered on WeChat open platform\n  * `nonce_str` nonce_str is a random string\n  * `package` package is static value\n  * `partner_id` an unique merchant ID assigned by WeChat Pay\n  * `prepay_id` an unique trading ID assigned by WeChat Pay\n  * `sign` A signature\n  * `timestamp` Specifies the current time in epoch format\n"
    @type t :: %__MODULE__{
            app_id: binary,
            nonce_str: binary,
            package: binary,
            partner_id: binary,
            prepay_id: binary,
            sign: binary,
            timestamp: binary
          }
  )
end