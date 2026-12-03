defmodule Stripe.Reserve.Plan do
  use Stripe.Entity

  @moduledoc "ReservePlans are used to automatically place holds on a merchant's funds until the plan expires. It takes a portion of each incoming Charge (including those resulting from a Transfer from a platform account)."
  (
    defstruct [
      :created,
      :created_by,
      :currency,
      :destination,
      :disabled_at,
      :fixed_release,
      :id,
      :livemode,
      :manual_release,
      :metadata,
      :object,
      :percent,
      :rolling_release,
      :status,
      :type
    ]

    @typedoc "The `reserve.plan` type.\n\n  * `created` Time at which the object was created. Measured in seconds since the Unix epoch.\n  * `created_by` Indicates which party created this ReservePlan.\n  * `currency` Three-letter [ISO currency code](https://www.iso.org/iso-4217-currency-codes.html), in lowercase. Must be a [supported currency](https://stripe.com/docs/currencies). An unset currency indicates that the plan applies to all currencies.\n  * `destination` The balance destination to which the reserved funds are sent.\n  * `disabled_at` Time at which the ReservePlan was disabled.\n  * `fixed_release` \n  * `id` Unique identifier for the object.\n  * `livemode` If the object exists in live mode, the value is `true`. If the object exists in test mode, the value is `false`.\n  * `manual_release` \n  * `metadata` Set of [key-value pairs](https://docs.stripe.com/api/metadata) that you can attach to an object. This can be useful for storing additional information about the object in a structured format.\n  * `object` String representing the object's type. Objects of the same type share the same value.\n  * `percent` The percent of each Charge to reserve.\n  * `rolling_release` \n  * `status` The current status of the ReservePlan. The ReservePlan only affects charges if it is `active`.\n  * `type` The type of the ReservePlan.\n"
    @type t :: %__MODULE__{
            created: integer,
            created_by: binary,
            currency: binary | nil,
            destination: binary,
            disabled_at: integer | nil,
            fixed_release: term,
            id: binary,
            livemode: boolean,
            manual_release: term,
            metadata: term,
            object: binary,
            percent: integer,
            rolling_release: term,
            status: binary,
            type: binary
          }
  )
end