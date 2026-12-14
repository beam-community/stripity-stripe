defmodule Stripe.Reserve.Hold do
  use Stripe.Entity

  @moduledoc "A ReserveHold holds a portion of an account's funds until it's released. Stripe or the account's platform can create a ReserveHold directly, and a ReservePlan creates ReserveHolds automatically from incoming Charges."
  (
    defstruct [
      :amount,
      :amount_releasable,
      :created,
      :created_by,
      :currency,
      :destination,
      :id,
      :is_releasable,
      :livemode,
      :metadata,
      :object,
      :reason,
      :release_details,
      :release_schedule,
      :reserve_plan,
      :source_charge,
      :source_type
    ]

    @typedoc "The `reserve.hold` type.\n\n  * `amount` Amount reserved. A positive integer representing how much is reserved in the [smallest currency unit](https://docs.stripe.com/currencies#zero-decimal).\n  * `amount_releasable` Amount in cents that can be released from this ReserveHold\n  * `created` Time at which the object was created. Measured in seconds since the Unix epoch.\n  * `created_by` Indicates which party created this ReserveHold.\n  * `currency` Three-letter [ISO currency code](https://www.iso.org/iso-4217-currency-codes.html), in lowercase. Must be a [supported currency](https://stripe.com/docs/currencies).\n  * `destination` The balance destination to which the reserved funds are sent.\n  * `id` Unique identifier for the object.\n  * `is_releasable` Whether there are any funds available to release on this ReserveHold. Note that if the ReserveHold is in the process of being released, this could be false, even though the funds haven't been fully released yet.\n  * `livemode` If the object exists in live mode, the value is `true`. If the object exists in test mode, the value is `false`.\n  * `metadata` Set of [key-value pairs](https://docs.stripe.com/api/metadata) that you can attach to an object. This can be useful for storing additional information about the object in a structured format.\n  * `object` String representing the object's type. Objects of the same type share the same value.\n  * `reason` The reason for the ReserveHold.\n  * `release_details` List of ReserveReleases and the amounts released from this ReserveHold.\n  * `release_schedule` \n  * `reserve_plan` The ReservePlan which produced this ReserveHold (i.e., resplan_123)\n  * `source_charge` The Charge which funded this ReserveHold (e.g., ch_123)\n  * `source_type` Which source balance type this ReserveHold reserves funds from. One of `bank_account`, `card`, or `fpx`.\n"
    @type t :: %__MODULE__{
            amount: integer,
            amount_releasable: integer,
            created: integer,
            created_by: binary,
            currency: binary,
            destination: binary,
            id: binary,
            is_releasable: boolean,
            livemode: boolean,
            metadata: term,
            object: binary,
            reason: binary,
            release_details: term,
            release_schedule: term,
            reserve_plan: (binary | Stripe.Reserve.Plan.t()) | nil,
            source_charge: (binary | Stripe.Charge.t()) | nil,
            source_type: binary
          }
  )
end