defmodule Stripe.LineItem do
  use Stripe.Entity

  @moduledoc "Invoice Line Items represent the individual lines within an [invoice](https://docs.stripe.com/api/invoices) and only exist within the context of an invoice.\n\nEach line item is backed by either an [invoice item](https://docs.stripe.com/api/invoiceitems) or a [subscription item](https://docs.stripe.com/api/subscription_items)."
  (
    defstruct [
      :amount,
      :currency,
      :description,
      :discount_amounts,
      :discountable,
      :discounts,
      :id,
      :invoice,
      :livemode,
      :metadata,
      :object,
      :parent,
      :period,
      :pretax_credit_amounts,
      :pricing,
      :quantity,
      :quantity_decimal,
      :subscription,
      :subtotal,
      :taxes
    ]

    @typedoc "The `line_item` type.\n\n  * `amount` The amount, in cents (or local equivalent).\n  * `currency` Three-letter [ISO currency code](https://www.iso.org/iso-4217-currency-codes.html), in lowercase. Must be a [supported currency](https://stripe.com/docs/currencies).\n  * `description` An arbitrary string attached to the object. Often useful for displaying to users.\n  * `discount_amounts` The amount of discount calculated per discount for this line item.\n  * `discountable` If true, discounts will apply to this line item. Always false for prorations.\n  * `discounts` The discounts applied to the invoice line item. Line item discounts are applied before invoice discounts. Use `expand[]=discounts` to expand each discount.\n  * `id` Unique identifier for the object.\n  * `invoice` The ID of the invoice that contains this line item.\n  * `livemode` If the object exists in live mode, the value is `true`. If the object exists in test mode, the value is `false`.\n  * `metadata` Set of [key-value pairs](https://docs.stripe.com/api/metadata) that you can attach to an object. This can be useful for storing additional information about the object in a structured format. Note that for line items with `type=subscription`, `metadata` reflects the current metadata from the subscription associated with the line item, unless the invoice line was directly updated with different metadata after creation.\n  * `object` String representing the object's type. Objects of the same type share the same value.\n  * `parent` The parent that generated this line item.\n  * `period` \n  * `pretax_credit_amounts` Contains pretax credit amounts (ex: discount, credit grants, etc) that apply to this line item.\n  * `pricing` The pricing information of the line item.\n  * `quantity` Quantity of units for the invoice line item in integer format, with any decimal precision truncated. For the line item's full-precision decimal quantity, use `quantity_decimal`. This field will be deprecated in favor of `quantity_decimal` in a future version. If the line item is a proration or subscription, the quantity of the subscription that the proration was computed for.\n  * `quantity_decimal` Non-negative decimal with at most 12 decimal places. The quantity of units for the line item.\n  * `subscription` \n  * `subtotal` The subtotal of the line item, in cents (or local equivalent), before any discounts or taxes.\n  * `taxes` The tax information of the line item.\n"
    @type t :: %__MODULE__{
            amount: integer,
            currency: binary,
            description: binary | nil,
            discount_amounts: term | nil,
            discountable: boolean,
            discounts: term,
            id: binary,
            invoice: binary | nil,
            livemode: boolean,
            metadata: term,
            object: binary,
            parent: term | nil,
            period: term,
            pretax_credit_amounts: term | nil,
            pricing: term | nil,
            quantity: integer | nil,
            quantity_decimal: binary | nil,
            subscription: (binary | Stripe.Subscription.t()) | nil,
            subtotal: integer,
            taxes: term | nil
          }
  )

  (
    @typedoc nil
    @type discounts :: %{
            optional(:coupon) => binary,
            optional(:discount) => binary,
            optional(:promotion_code) => binary
          }
  )

  (
    @typedoc "The period associated with this invoice item. When set to different values, the period will be rendered on the invoice. If you have [Stripe Revenue Recognition](https://docs.stripe.com/revenue-recognition) enabled, the period will be used to recognize and defer revenue. See the [Revenue Recognition documentation](https://docs.stripe.com/revenue-recognition/methodology/subscriptions-and-invoicing) for details."
    @type period :: %{optional(:end) => integer, optional(:start) => integer}
  )

  (
    @typedoc "Data used to generate a new [Price](https://docs.stripe.com/api/prices) object inline."
    @type price_data :: %{
            optional(:currency) => binary,
            optional(:product) => binary,
            optional(:product_data) => product_data,
            optional(:tax_behavior) => :exclusive | :inclusive | :unspecified,
            optional(:unit_amount) => integer,
            optional(:unit_amount_decimal) => binary
          }
  )

  (
    @typedoc "The pricing information for the invoice item."
    @type pricing :: %{optional(:price) => binary}
  )

  (
    @typedoc "Data used to generate a new [Product](https://docs.stripe.com/api/products) object inline. One of `product` or `product_data` is required."
    @type product_data :: %{
            optional(:description) => binary,
            optional(:images) => list(binary),
            optional(:metadata) => %{optional(binary) => binary},
            optional(:name) => binary,
            optional(:tax_code) => binary,
            optional(:tax_details) => tax_details,
            optional(:unit_label) => binary
          }
  )

  (
    @typedoc nil
    @type tax_amounts :: %{
            optional(:amount) => integer,
            optional(:tax_rate_data) => tax_rate_data,
            optional(:taxability_reason) =>
              :customer_exempt
              | :not_collecting
              | :not_subject_to_tax
              | :not_supported
              | :portion_product_exempt
              | :portion_reduced_rated
              | :portion_standard_rated
              | :product_exempt
              | :product_exempt_holiday
              | :proportionally_rated
              | :reduced_rated
              | :reverse_charge
              | :standard_rated
              | :taxable_basis_reduced
              | :zero_rated,
            optional(:taxable_amount) => integer
          }
  )

  (
    @typedoc "Tax details for this product, including the [tax code](/tax/tax-codes) and an optional performance location."
    @type tax_details :: %{
            optional(:performance_location) => binary,
            optional(:tax_code) => binary | binary
          }
  )

  (
    @typedoc "Data to find or create a TaxRate object.\n\nStripe automatically creates or reuses a TaxRate object for each tax amount. If the `tax_rate_data` exactly matches a previous value, Stripe will reuse the TaxRate object. TaxRate objects created automatically by Stripe are immediately archived, do not appear in the line item’s `tax_rates`, and cannot be directly added to invoices, payments, or line items."
    @type tax_rate_data :: %{
            optional(:country) => binary,
            optional(:description) => binary,
            optional(:display_name) => binary,
            optional(:inclusive) => boolean,
            optional(:jurisdiction) => binary,
            optional(:jurisdiction_level) =>
              :city | :country | :county | :district | :multiple | :state,
            optional(:percentage) => number,
            optional(:state) => binary,
            optional(:tax_type) =>
              :admissions_tax
              | :amusement_tax
              | :attendance_tax
              | :communications_tax
              | :digital_excise_tax
              | :entertainment_tax
              | :get_fund
              | :gross_receipts_tax
              | :gst
              | :hospitality_tax
              | :hst
              | :igst
              | :jct
              | :lease_tax
              | :luxury_tax
              | :mass_transit_parking_tax
              | :nhil
              | :parking_tax
              | :pst
              | :qst
              | :resort_tax
              | :retail_delivery_fee
              | :rst
              | :sales_tax
              | :service_tax
              | :tourism_tax
              | :utility_users_tax
              | :vat
          }
  )

  (
    nil

    @doc "<p>When retrieving an invoice, you’ll get a <strong>lines</strong> property containing the total count of line items and the first handful of those items. There is also a URL where you can retrieve the full (paginated) list of line items.</p>\n\n#### Details\n\n * Method: `get`\n * Path: `/v1/invoices/{invoice}/lines`\n"
    (
      @spec list(
              invoice :: binary(),
              params :: %{
                optional(:ending_before) => binary,
                optional(:expand) => list(binary),
                optional(:limit) => integer,
                optional(:starting_after) => binary
              },
              opts :: Keyword.t()
            ) ::
              {:ok, Stripe.List.t(Stripe.LineItem.t())}
              | {:error, Stripe.ApiErrors.t()}
              | {:error, term()}
      def list(invoice, params \\ %{}, opts \\ []) do
        path =
          Stripe.OpenApi.Path.replace_path_params(
            "/v1/invoices/{invoice}/lines",
            [
              %{
                __struct__: OpenApiGen.Blueprint.Parameter,
                in: "path",
                name: "invoice",
                required: true,
                schema: %{
                  __struct__: OpenApiGen.Blueprint.Parameter.Schema,
                  any_of: [],
                  items: [],
                  name: "invoice",
                  properties: [],
                  title: nil,
                  type: "string"
                }
              }
            ],
            [invoice]
          )

        opts
        |> Stripe.Request.new_request()
        |> Stripe.Request.put_endpoint(path)
        |> Stripe.Request.put_params(params)
        |> Stripe.Request.put_method(:get)
        |> Stripe.Request.make_request()
      end
    )
  )

  (
    nil

    @doc "<p>Updates an invoice’s line item. Some fields, such as <code>tax_amounts</code>, only live on the invoice line item,\nso they can only be updated through this endpoint. Other fields, such as <code>amount</code>, live on both the invoice\nitem and the invoice line item, so updates on this endpoint will propagate to the invoice item as well.\nUpdating an invoice’s line item is only possible before the invoice is finalized.</p>\n\n#### Details\n\n * Method: `post`\n * Path: `/v1/invoices/{invoice}/lines/{line_item_id}`\n"
    (
      @spec update(
              invoice :: binary(),
              line_item_id :: binary(),
              params :: %{
                optional(:amount) => integer,
                optional(:description) => binary,
                optional(:discountable) => boolean,
                optional(:discounts) => list(discounts) | binary,
                optional(:expand) => list(binary),
                optional(:metadata) => %{optional(binary) => binary} | binary,
                optional(:period) => period,
                optional(:price_data) => price_data,
                optional(:pricing) => pricing,
                optional(:quantity) => integer,
                optional(:quantity_decimal) => binary,
                optional(:tax_amounts) => list(tax_amounts) | binary,
                optional(:tax_rates) => list(binary) | binary
              },
              opts :: Keyword.t()
            ) :: {:ok, Stripe.LineItem.t()} | {:error, Stripe.ApiErrors.t()} | {:error, term()}
      def update(invoice, line_item_id, params \\ %{}, opts \\ []) do
        path =
          Stripe.OpenApi.Path.replace_path_params(
            "/v1/invoices/{invoice}/lines/{line_item_id}",
            [
              %{
                __struct__: OpenApiGen.Blueprint.Parameter,
                in: "path",
                name: "invoice",
                required: true,
                schema: %{
                  __struct__: OpenApiGen.Blueprint.Parameter.Schema,
                  any_of: [],
                  items: [],
                  name: "invoice",
                  properties: [],
                  title: nil,
                  type: "string"
                }
              },
              %{
                __struct__: OpenApiGen.Blueprint.Parameter,
                in: "path",
                name: "line_item_id",
                required: true,
                schema: %{
                  __struct__: OpenApiGen.Blueprint.Parameter.Schema,
                  any_of: [],
                  items: [],
                  name: "line_item_id",
                  properties: [],
                  title: nil,
                  type: "string"
                }
              }
            ],
            [invoice, line_item_id]
          )

        opts
        |> Stripe.Request.new_request()
        |> Stripe.Request.put_endpoint(path)
        |> Stripe.Request.put_params(params)
        |> Stripe.Request.put_method(:post)
        |> Stripe.Request.make_request()
      end
    )
  )
end