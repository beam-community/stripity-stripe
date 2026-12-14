defmodule Stripe.Tax.CalculationLineItem do
  use Stripe.Entity
  @moduledoc "A Tax Calculation Line Item represents a single item in a tax calculation."
  (
    defstruct [
      :amount,
      :amount_tax,
      :id,
      :livemode,
      :metadata,
      :object,
      :performance_location,
      :product,
      :quantity,
      :reference,
      :tax_behavior,
      :tax_breakdown,
      :tax_code
    ]

    @typedoc "The `tax.calculation_line_item` type.\n\n  * `amount` The line item amount in the [smallest currency unit](https://docs.stripe.com/currencies#minor-units). If `tax_behavior=inclusive`, then this amount includes taxes. Otherwise, taxes were calculated on top of this amount.\n  * `amount_tax` The amount of tax calculated for this line item, in the [smallest currency unit](https://docs.stripe.com/currencies#minor-units).\n  * `id` Unique identifier for the object.\n  * `livemode` If the object exists in live mode, the value is `true`. If the object exists in test mode, the value is `false`.\n  * `metadata` Set of [key-value pairs](https://docs.stripe.com/api/metadata) that you can attach to an object. This can be useful for storing additional information about the object in a structured format.\n  * `object` String representing the object's type. Objects of the same type share the same value.\n  * `performance_location` Indicates the line item represents a performance where the venue location might determine the tax, not the customer address. Leave empty if the tax code doesn't require a tax location. If you provide this value for tax codes with an `optional` location requirement, it overrides the customer address.\n  * `product` The ID of an existing [Product](https://docs.stripe.com/api/products/object).\n  * `quantity` The number of units of the item being purchased. For reversals, this is the quantity reversed.\n  * `reference` A custom identifier for this line item.\n  * `tax_behavior` Specifies whether the `amount` includes taxes. If `tax_behavior=inclusive`, then the amount includes taxes.\n  * `tax_breakdown` Detailed account of taxes relevant to this line item.\n  * `tax_code` The [tax code](https://docs.stripe.com/tax/tax-categories) ID used for this resource.\n"
    @type t :: %__MODULE__{
            amount: integer,
            amount_tax: integer,
            id: binary,
            livemode: boolean,
            metadata: term | nil,
            object: binary,
            performance_location: binary | nil,
            product: binary | nil,
            quantity: integer,
            reference: binary,
            tax_behavior: binary,
            tax_breakdown: term | nil,
            tax_code: binary
          }
  )
end