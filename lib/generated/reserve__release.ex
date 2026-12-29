defmodule Stripe.Reserve.Release do
  use Stripe.Entity
  @moduledoc "ReserveReleases represent the release of funds from a ReserveHold."
  (
    defstruct [
      :amount,
      :created,
      :created_by,
      :currency,
      :destination,
      :id,
      :livemode,
      :metadata,
      :object,
      :reason,
      :released_at,
      :reserve_hold,
      :reserve_plan,
      :source_transaction
    ]

    @typedoc "The `reserve.release` type.\n\n  * `amount` Amount released. A positive integer representing how much is released in the [smallest currency unit](https://docs.stripe.com/currencies#zero-decimal).\n  * `created` Time at which the object was created. Measured in seconds since the Unix epoch.\n  * `created_by` Indicates which party created this ReserveRelease.\n  * `currency` Three-letter [ISO currency code](https://www.iso.org/iso-4217-currency-codes.html), in lowercase. Must be a [supported currency](https://stripe.com/docs/currencies).\n  * `destination` The balance destination to which the released funds are sent.\n  * `id` Unique identifier for the object.\n  * `livemode` If the object exists in live mode, the value is `true`. If the object exists in test mode, the value is `false`.\n  * `metadata` Set of [key-value pairs](https://docs.stripe.com/api/metadata) that you can attach to an object. This can be useful for storing additional information about the object in a structured format.\n  * `object` String representing the object's type. Objects of the same type share the same value.\n  * `reason` The reason for the ReserveRelease, indicating why the funds were released.\n  * `released_at` The release timestamp of the funds.\n  * `reserve_hold` The ReserveHold this ReserveRelease is associated with.\n  * `reserve_plan` The ReservePlan ID this ReserveRelease is associated with. This field is only populated if a ReserveRelease is created by a ReservePlan disable operation, or from a scheduled ReservedHold expiry.\n  * `source_transaction` \n"
    @type t :: %__MODULE__{
            amount: integer,
            created: integer,
            created_by: binary,
            currency: binary,
            destination: binary,
            id: binary,
            livemode: boolean,
            metadata: term,
            object: binary,
            reason: binary,
            released_at: integer,
            reserve_hold: (binary | Stripe.Reserve.Hold.t()) | nil,
            reserve_plan: (binary | Stripe.Reserve.Plan.t()) | nil,
            source_transaction: term
          }
  )
end