defmodule Stripe.TaxRate do
  use Stripe.Entity

  @moduledoc "Tax rates can be applied to [invoices](/invoicing/taxes/tax-rates), [subscriptions](/billing/taxes/tax-rates) and [Checkout Sessions](/payments/checkout/use-manual-tax-rates) to collect tax.\n\nRelated guide: [Tax rates](/billing/taxes/tax-rates)"
  (
    defstruct [
      :active,
      :country,
      :created,
      :description,
      :display_name,
      :effective_percentage,
      :flat_amount,
      :id,
      :inclusive,
      :jurisdiction,
      :jurisdiction_level,
      :livemode,
      :metadata,
      :object,
      :percentage,
      :rate_type,
      :state,
      :tax_type
    ]

    @typedoc "The `tax_rate` type.\n\n  * `active` Defaults to `true`. When set to `false`, this tax rate cannot be used with new applications or Checkout Sessions, but will still work for subscriptions and invoices that already have it set.\n  * `country` Two-letter country code ([ISO 3166-1 alpha-2](https://en.wikipedia.org/wiki/ISO_3166-1_alpha-2)).\n  * `created` Time at which the object was created. Measured in seconds since the Unix epoch.\n  * `description` An arbitrary string attached to the tax rate for your internal use only. It will not be visible to your customers.\n  * `display_name` The display name of the tax rates as it will appear to your customer on their receipt email, PDF, and the hosted invoice page.\n  * `effective_percentage` Actual/effective tax rate percentage out of 100. For tax calculations with automatic_tax[enabled]=true,\nthis percentage reflects the rate actually used to calculate tax based on the product's taxability\nand whether the user is registered to collect taxes in the corresponding jurisdiction.\n  * `flat_amount` The amount of the tax rate when the `rate_type` is `flat_amount`. Tax rates with `rate_type` `percentage` can vary based on the transaction, resulting in this field being `null`. This field exposes the amount and currency of the flat tax rate.\n  * `id` Unique identifier for the object.\n  * `inclusive` This specifies if the tax rate is inclusive or exclusive.\n  * `jurisdiction` The jurisdiction for the tax rate. You can use this label field for tax reporting purposes. It also appears on your customer’s invoice.\n  * `jurisdiction_level` The level of the jurisdiction that imposes this tax rate. Will be `null` for manually defined tax rates.\n  * `livemode` If the object exists in live mode, the value is `true`. If the object exists in test mode, the value is `false`.\n  * `metadata` Set of [key-value pairs](https://docs.stripe.com/api/metadata) that you can attach to an object. This can be useful for storing additional information about the object in a structured format.\n  * `object` String representing the object's type. Objects of the same type share the same value.\n  * `percentage` Tax rate percentage out of 100. For tax calculations with automatic_tax[enabled]=true, this percentage includes the statutory tax rate of non-taxable jurisdictions.\n  * `rate_type` Indicates the type of tax rate applied to the taxable amount. This value can be `null` when no tax applies to the location. This field is only present for TaxRates created by Stripe Tax.\n  * `state` [ISO 3166-2 subdivision code](https://en.wikipedia.org/wiki/ISO_3166-2), without country prefix. For example, \"NY\" for New York, United States.\n  * `tax_type` The high-level tax type, such as `vat` or `sales_tax`.\n"
    @type t :: %__MODULE__{
            active: boolean,
            country: binary | nil,
            created: integer,
            description: binary | nil,
            display_name: binary,
            effective_percentage: term | nil,
            flat_amount: Stripe.TaxRateFlatAmount.t() | nil,
            id: binary,
            inclusive: boolean,
            jurisdiction: binary | nil,
            jurisdiction_level: binary | nil,
            livemode: boolean,
            metadata: term | nil,
            object: binary,
            percentage: term,
            rate_type: binary | nil,
            state: binary | nil,
            tax_type: binary | nil
          }
  )

  (
    @typedoc nil
    @type created :: %{
            optional(:gt) => integer,
            optional(:gte) => integer,
            optional(:lt) => integer,
            optional(:lte) => integer
          }
  )

  (
    nil

    @doc "<p>Returns a list of your tax rates. Tax rates are returned sorted by creation date, with the most recently created tax rates appearing first.</p>\n\n#### Details\n\n * Method: `get`\n * Path: `/v1/tax_rates`\n"
    (
      @spec list(
              params :: %{
                optional(:active) => boolean,
                optional(:created) => created | integer,
                optional(:ending_before) => binary,
                optional(:expand) => list(binary),
                optional(:inclusive) => boolean,
                optional(:limit) => integer,
                optional(:starting_after) => binary
              },
              opts :: Keyword.t()
            ) ::
              {:ok, Stripe.List.t(Stripe.TaxRate.t())}
              | {:error, Stripe.ApiErrors.t()}
              | {:error, term()}
      def list(params \\ %{}, opts \\ []) do
        path = Stripe.OpenApi.Path.replace_path_params("/v1/tax_rates", [], [])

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

    @doc "<p>Retrieves a tax rate with the given ID</p>\n\n#### Details\n\n * Method: `get`\n * Path: `/v1/tax_rates/{tax_rate}`\n"
    (
      @spec retrieve(
              tax_rate :: binary(),
              params :: %{optional(:expand) => list(binary)},
              opts :: Keyword.t()
            ) :: {:ok, Stripe.TaxRate.t()} | {:error, Stripe.ApiErrors.t()} | {:error, term()}
      def retrieve(tax_rate, params \\ %{}, opts \\ []) do
        path =
          Stripe.OpenApi.Path.replace_path_params(
            "/v1/tax_rates/{tax_rate}",
            [
              %{
                __struct__: OpenApiGen.Blueprint.Parameter,
                in: "path",
                name: "tax_rate",
                required: true,
                schema: %{
                  __struct__: OpenApiGen.Blueprint.Parameter.Schema,
                  any_of: [],
                  items: [],
                  name: "tax_rate",
                  properties: [],
                  title: nil,
                  type: "string"
                }
              }
            ],
            [tax_rate]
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

    @doc "<p>Creates a new tax rate.</p>\n\n#### Details\n\n * Method: `post`\n * Path: `/v1/tax_rates`\n"
    (
      @spec create(
              params :: %{
                optional(:active) => boolean,
                optional(:country) => binary,
                optional(:description) => binary,
                optional(:display_name) => binary,
                optional(:expand) => list(binary),
                optional(:inclusive) => boolean,
                optional(:jurisdiction) => binary,
                optional(:metadata) => %{optional(binary) => binary},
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
              },
              opts :: Keyword.t()
            ) :: {:ok, Stripe.TaxRate.t()} | {:error, Stripe.ApiErrors.t()} | {:error, term()}
      def create(params \\ %{}, opts \\ []) do
        path = Stripe.OpenApi.Path.replace_path_params("/v1/tax_rates", [], [])

        opts
        |> Stripe.Request.new_request()
        |> Stripe.Request.put_endpoint(path)
        |> Stripe.Request.put_params(params)
        |> Stripe.Request.put_method(:post)
        |> Stripe.Request.make_request()
      end
    )
  )

  (
    nil

    @doc "<p>Updates an existing tax rate.</p>\n\n#### Details\n\n * Method: `post`\n * Path: `/v1/tax_rates/{tax_rate}`\n"
    (
      @spec update(
              tax_rate :: binary(),
              params :: %{
                optional(:active) => boolean,
                optional(:country) => binary,
                optional(:description) => binary,
                optional(:display_name) => binary,
                optional(:expand) => list(binary),
                optional(:jurisdiction) => binary,
                optional(:metadata) => %{optional(binary) => binary} | binary,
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
              },
              opts :: Keyword.t()
            ) :: {:ok, Stripe.TaxRate.t()} | {:error, Stripe.ApiErrors.t()} | {:error, term()}
      def update(tax_rate, params \\ %{}, opts \\ []) do
        path =
          Stripe.OpenApi.Path.replace_path_params(
            "/v1/tax_rates/{tax_rate}",
            [
              %{
                __struct__: OpenApiGen.Blueprint.Parameter,
                in: "path",
                name: "tax_rate",
                required: true,
                schema: %{
                  __struct__: OpenApiGen.Blueprint.Parameter.Schema,
                  any_of: [],
                  items: [],
                  name: "tax_rate",
                  properties: [],
                  title: nil,
                  type: "string"
                }
              }
            ],
            [tax_rate]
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