defmodule Stripe.SubscriptionSchedule do
  use Stripe.Entity

  @moduledoc "A subscription schedule allows you to create and manage the lifecycle of a subscription by predefining expected changes.\n\nRelated guide: [Subscription schedules](https://docs.stripe.com/billing/subscriptions/subscription-schedules)"
  (
    defstruct [
      :application,
      :billing_mode,
      :canceled_at,
      :completed_at,
      :created,
      :current_phase,
      :customer,
      :customer_account,
      :default_settings,
      :end_behavior,
      :id,
      :livemode,
      :metadata,
      :object,
      :pause_schedules,
      :phases,
      :released_at,
      :released_subscription,
      :status,
      :subscription,
      :test_clock
    ]

    @typedoc "The `subscription_schedule` type.\n\n  * `application` ID of the Connect Application that created the schedule.\n  * `billing_mode` \n  * `canceled_at` Time at which the subscription schedule was canceled. Measured in seconds since the Unix epoch.\n  * `completed_at` Time at which the subscription schedule was completed. Measured in seconds since the Unix epoch.\n  * `created` Time at which the object was created. Measured in seconds since the Unix epoch.\n  * `current_phase` Object representing the start and end dates for the current phase of the subscription schedule, if it is `active`.\n  * `customer` ID of the customer who owns the subscription schedule.\n  * `customer_account` ID of the account who owns the subscription schedule.\n  * `default_settings` \n  * `end_behavior` Behavior of the subscription schedule and underlying subscription when it ends. Possible values are `release` or `cancel` with the default being `release`. `release` will end the subscription schedule and keep the underlying subscription running. `cancel` will end the subscription schedule and cancel the underlying subscription.\n  * `id` Unique identifier for the object.\n  * `livemode` If the object exists in live mode, the value is `true`. If the object exists in test mode, the value is `false`.\n  * `metadata` Set of [key-value pairs](https://docs.stripe.com/api/metadata) that you can attach to an object. This can be useful for storing additional information about the object in a structured format.\n  * `object` String representing the object's type. Objects of the same type share the same value.\n  * `pause_schedules` The pause schedules for this subscription schedule.\n  * `phases` Configuration for the subscription schedule's phases.\n  * `released_at` Time at which the subscription schedule was released. Measured in seconds since the Unix epoch.\n  * `released_subscription` ID of the subscription once managed by the subscription schedule (if it is released).\n  * `status` The present status of the subscription schedule. Possible values are `not_started`, `active`, `completed`, `released`, and `canceled`. You can read more about the different states in our [behavior guide](https://docs.stripe.com/billing/subscriptions/subscription-schedules).\n  * `subscription` ID of the subscription managed by the subscription schedule.\n  * `test_clock` ID of the test clock this subscription schedule belongs to.\n"
    @type t :: %__MODULE__{
            application: (binary | Stripe.Application.t() | Stripe.DeletedApplication.t()) | nil,
            billing_mode: term,
            canceled_at: integer | nil,
            completed_at: integer | nil,
            created: integer,
            current_phase: term | nil,
            customer: binary | Stripe.Customer.t() | Stripe.DeletedCustomer.t(),
            customer_account: binary | nil,
            default_settings: term,
            end_behavior: binary,
            id: binary,
            livemode: boolean,
            metadata: term | nil,
            object: binary,
            pause_schedules: term,
            phases: term,
            released_at: integer | nil,
            released_subscription: binary | nil,
            status: binary,
            subscription: (binary | Stripe.Subscription.t()) | nil,
            test_clock: (binary | Stripe.TestHelpers.TestClock.t()) | nil
          }
  )

  (
    @typedoc nil
    @type add_invoice_items :: %{
            optional(:discountable) => boolean,
            optional(:discounts) => list(discounts),
            optional(:metadata) => %{optional(binary) => binary},
            optional(:period) => period,
            optional(:price) => binary,
            optional(:price_data) => price_data,
            optional(:quantity) => integer,
            optional(:tax_rates) => list(binary) | binary
          }
  )

  (
    @typedoc "Automatic tax settings for this phase."
    @type automatic_tax :: %{optional(:enabled) => boolean, optional(:liability) => liability}
  )

  (
    @typedoc "Controls what to bill for when pausing the subscription."
    @type bill_for :: %{
            optional(:outstanding_usage_through) => outstanding_usage_through,
            optional(:unused_time_from) => unused_time_from
          }
  )

  (
    @typedoc "Controls how prorations and invoices for subscriptions are calculated and orchestrated."
    @type billing_mode :: %{
            optional(:flexible) => flexible,
            optional(:type) => :classic | :flexible
          }
  )

  (
    @typedoc nil
    @type billing_thresholds :: %{
            optional(:amount_gte) => integer,
            optional(:reset_billing_cycle_anchor) => boolean
          }
  )

  (
    @typedoc nil
    @type canceled_at :: %{
            optional(:gt) => integer,
            optional(:gte) => integer,
            optional(:lt) => integer,
            optional(:lte) => integer
          }
  )

  (
    @typedoc nil
    @type completed_at :: %{
            optional(:gt) => integer,
            optional(:gte) => integer,
            optional(:lt) => integer,
            optional(:lte) => integer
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
    @typedoc nil
    @type custom_fields :: %{optional(:name) => binary, optional(:value) => binary}
  )

  (
    @typedoc "Object representing the subscription schedule's default settings."
    @type default_settings :: %{
            optional(:application_fee_percent) => number,
            optional(:automatic_tax) => automatic_tax,
            optional(:billing_cycle_anchor) => :automatic | :phase_start,
            optional(:billing_thresholds) => billing_thresholds | binary,
            optional(:collection_method) => :charge_automatically | :send_invoice,
            optional(:default_payment_method) => binary,
            optional(:description) => binary | binary,
            optional(:invoice_settings) => invoice_settings,
            optional(:on_behalf_of) => binary | binary,
            optional(:transfer_data) => transfer_data | binary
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
    @typedoc "The duration after which to resume the subscription. Required when `type` is `duration`."
    @type duration :: %{
            optional(:interval) => :day | :month | :week | :year,
            optional(:interval_count) => integer
          }
  )

  (
    @typedoc "End of the invoice item period."
    @type end_field :: %{
            optional(:timestamp) => integer,
            optional(:type) => :min_item_period_end | :phase_end | :timestamp
          }
  )

  (
    @typedoc "Configure behavior for flexible billing mode."
    @type flexible :: %{optional(:proration_discounts) => :included | :itemized}
  )

  (
    @typedoc "All invoices will be billed using the specified settings."
    @type invoice_settings :: %{
            optional(:account_tax_ids) => list(binary) | binary,
            optional(:custom_fields) => list(custom_fields) | binary,
            optional(:days_until_due) => integer,
            optional(:description) => binary | binary,
            optional(:footer) => binary | binary,
            optional(:issuer) => issuer
          }
  )

  (
    @typedoc "The connected account that issues the invoice. The invoice is presented with the branding and support information of the specified account."
    @type issuer :: %{optional(:account) => binary, optional(:type) => :account | :self}
  )

  (
    @typedoc nil
    @type items :: %{
            optional(:billing_thresholds) => billing_thresholds | binary,
            optional(:discounts) => list(discounts) | binary,
            optional(:metadata) => %{optional(binary) => binary},
            optional(:plan) => binary,
            optional(:price) => binary,
            optional(:price_data) => price_data,
            optional(:quantity) => integer,
            optional(:tax_rates) => list(binary) | binary
          }
  )

  (
    @typedoc "The account that's liable for tax. If set, the business address and tax registrations required to perform the tax calculation are loaded from this account. The tax transaction is returned in the report of the connected account."
    @type liability :: %{optional(:account) => binary, optional(:type) => :account | :self}
  )

  (
    @typedoc "Controls whether to collect metered usage accrued up to the pause date."
    @type outstanding_usage_through :: %{optional(:type) => :none | :pause_at}
  )

  (
    @typedoc "Configuration for when and how the subscription pauses."
    @type pause :: %{optional(:pause_at) => pause_at, optional(:settings) => settings}
  )

  (
    @typedoc "When to pause the subscription."
    @type pause_at :: %{optional(:timestamp) => integer, optional(:type) => :now | :timestamp}
  )

  (
    @typedoc nil
    @type pause_schedules :: %{
            optional(:key) => binary,
            optional(:pause) => pause,
            optional(:resume) => resume
          }
  )

  (
    @typedoc "The period associated with this invoice item. If not set, `period.start.type` defaults to `max_item_period_start` and `period.end.type` defaults to `min_item_period_end`."
    @type period :: %{optional(:end) => end_field, optional(:start) => start}
  )

  (
    @typedoc nil
    @type phases :: %{
            optional(:add_invoice_items) => list(add_invoice_items),
            optional(:application_fee_percent) => number,
            optional(:automatic_tax) => automatic_tax,
            optional(:billing_cycle_anchor) => :automatic | :phase_start,
            optional(:billing_thresholds) => billing_thresholds | binary,
            optional(:collection_method) => :charge_automatically | :send_invoice,
            optional(:currency) => binary,
            optional(:default_payment_method) => binary,
            optional(:default_tax_rates) => list(binary) | binary,
            optional(:description) => binary | binary,
            optional(:discounts) => list(discounts) | binary,
            optional(:duration) => duration,
            optional(:end_date) => integer,
            optional(:invoice_settings) => invoice_settings,
            optional(:items) => list(items),
            optional(:metadata) => %{optional(binary) => binary},
            optional(:on_behalf_of) => binary,
            optional(:proration_behavior) => :always_invoice | :create_prorations | :none,
            optional(:transfer_data) => transfer_data,
            optional(:trial) => boolean,
            optional(:trial_end) => integer
          }
  )

  (
    @typedoc "Data used to generate a new [Price](https://docs.stripe.com/api/prices) object inline."
    @type price_data :: %{
            optional(:currency) => binary,
            optional(:product) => binary,
            optional(:recurring) => recurring,
            optional(:tax_behavior) => :exclusive | :inclusive | :unspecified,
            optional(:unit_amount) => integer,
            optional(:unit_amount_decimal) => binary
          }
  )

  (
    @typedoc "The recurring components of a price such as `interval` and `interval_count`."
    @type recurring :: %{
            optional(:interval) => :day | :month | :week | :year,
            optional(:interval_count) => integer
          }
  )

  (
    @typedoc nil
    @type released_at :: %{
            optional(:gt) => integer,
            optional(:gte) => integer,
            optional(:lt) => integer,
            optional(:lte) => integer
          }
  )

  (
    @typedoc "Configuration for when and how the subscription resumes."
    @type resume :: %{optional(:resume_at) => resume_at, optional(:settings) => settings}
  )

  (
    @typedoc "When to resume the subscription."
    @type resume_at :: %{
            optional(:duration) => duration,
            optional(:timestamp) => integer,
            optional(:type) => :duration | :now | :timestamp
          }
  )

  (
    @typedoc "Settings controlling billing behavior during the pause."
    @type settings :: %{
            optional(:bill_for) => bill_for,
            optional(:invoicing_behavior) => :invoice | :pending_invoice_item,
            optional(:type) => :subscription
          }
  )

  (
    @typedoc "Start of the invoice item period."
    @type start :: %{
            optional(:timestamp) => integer,
            optional(:type) => :max_item_period_start | :phase_start | :timestamp
          }
  )

  (
    @typedoc nil
    @type transfer_data :: %{
            optional(:amount_percent) => number,
            optional(:destination) => binary
          }
  )

  (
    @typedoc "Controls how unused time on subscription items is credited when pausing."
    @type unused_time_from :: %{optional(:type) => :item_current_period_start | :none | :pause_at}
  )

  (
    nil

    @doc "<p>Retrieves the list of your subscription schedules.</p>\n\n#### Details\n\n * Method: `get`\n * Path: `/v1/subscription_schedules`\n"
    (
      @spec list(
              params :: %{
                optional(:canceled_at) => canceled_at | integer,
                optional(:completed_at) => completed_at | integer,
                optional(:created) => created | integer,
                optional(:customer) => binary,
                optional(:customer_account) => binary,
                optional(:ending_before) => binary,
                optional(:expand) => list(binary),
                optional(:limit) => integer,
                optional(:released_at) => released_at | integer,
                optional(:scheduled) => boolean,
                optional(:starting_after) => binary
              },
              opts :: Keyword.t()
            ) ::
              {:ok, Stripe.List.t(Stripe.SubscriptionSchedule.t())}
              | {:error, Stripe.ApiErrors.t()}
              | {:error, term()}
      def list(params \\ %{}, opts \\ []) do
        path = Stripe.OpenApi.Path.replace_path_params("/v1/subscription_schedules", [], [])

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

    @doc "<p>Retrieves the details of an existing subscription schedule. You only need to supply the unique subscription schedule identifier that was returned upon subscription schedule creation.</p>\n\n#### Details\n\n * Method: `get`\n * Path: `/v1/subscription_schedules/{schedule}`\n"
    (
      @spec retrieve(
              schedule :: binary(),
              params :: %{optional(:expand) => list(binary)},
              opts :: Keyword.t()
            ) ::
              {:ok, Stripe.SubscriptionSchedule.t()}
              | {:error, Stripe.ApiErrors.t()}
              | {:error, term()}
      def retrieve(schedule, params \\ %{}, opts \\ []) do
        path =
          Stripe.OpenApi.Path.replace_path_params(
            "/v1/subscription_schedules/{schedule}",
            [
              %{
                __struct__: OpenApiGen.Blueprint.Parameter,
                in: "path",
                name: "schedule",
                required: true,
                schema: %{
                  __struct__: OpenApiGen.Blueprint.Parameter.Schema,
                  any_of: [],
                  items: [],
                  name: "schedule",
                  properties: [],
                  title: nil,
                  type: "string"
                }
              }
            ],
            [schedule]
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

    @doc "<p>Creates a new subscription schedule object. Each customer can have up to 500 active or scheduled subscriptions.</p>\n\n#### Details\n\n * Method: `post`\n * Path: `/v1/subscription_schedules`\n"
    (
      @spec create(
              params :: %{
                optional(:billing_mode) => billing_mode,
                optional(:customer) => binary,
                optional(:customer_account) => binary,
                optional(:default_settings) => default_settings,
                optional(:end_behavior) => :cancel | :none | :release | :renew,
                optional(:expand) => list(binary),
                optional(:from_subscription) => binary,
                optional(:metadata) => %{optional(binary) => binary} | binary,
                optional(:pause_schedules) => list(pause_schedules),
                optional(:phases) => list(phases),
                optional(:start_date) => integer | :now
              },
              opts :: Keyword.t()
            ) ::
              {:ok, Stripe.SubscriptionSchedule.t()}
              | {:error, Stripe.ApiErrors.t()}
              | {:error, term()}
      def create(params \\ %{}, opts \\ []) do
        path = Stripe.OpenApi.Path.replace_path_params("/v1/subscription_schedules", [], [])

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

    @doc "<p>Updates an existing subscription schedule.</p>\n\n#### Details\n\n * Method: `post`\n * Path: `/v1/subscription_schedules/{schedule}`\n"
    (
      @spec update(
              schedule :: binary(),
              params :: %{
                optional(:default_settings) => default_settings,
                optional(:end_behavior) => :cancel | :none | :release | :renew,
                optional(:expand) => list(binary),
                optional(:metadata) => %{optional(binary) => binary} | binary,
                optional(:pause_schedules) => list(pause_schedules) | binary,
                optional(:phases) => list(phases),
                optional(:proration_behavior) => :always_invoice | :create_prorations | :none
              },
              opts :: Keyword.t()
            ) ::
              {:ok, Stripe.SubscriptionSchedule.t()}
              | {:error, Stripe.ApiErrors.t()}
              | {:error, term()}
      def update(schedule, params \\ %{}, opts \\ []) do
        path =
          Stripe.OpenApi.Path.replace_path_params(
            "/v1/subscription_schedules/{schedule}",
            [
              %{
                __struct__: OpenApiGen.Blueprint.Parameter,
                in: "path",
                name: "schedule",
                required: true,
                schema: %{
                  __struct__: OpenApiGen.Blueprint.Parameter.Schema,
                  any_of: [],
                  items: [],
                  name: "schedule",
                  properties: [],
                  title: nil,
                  type: "string"
                }
              }
            ],
            [schedule]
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

  (
    nil

    @doc "<p>Cancels a subscription schedule and its associated subscription immediately (if the subscription schedule has an active subscription). A subscription schedule can only be canceled if its status is <code>not_started</code> or <code>active</code>.</p>\n\n#### Details\n\n * Method: `post`\n * Path: `/v1/subscription_schedules/{schedule}/cancel`\n"
    (
      @spec cancel(
              schedule :: binary(),
              params :: %{
                optional(:expand) => list(binary),
                optional(:invoice_now) => boolean,
                optional(:prorate) => boolean
              },
              opts :: Keyword.t()
            ) ::
              {:ok, Stripe.SubscriptionSchedule.t()}
              | {:error, Stripe.ApiErrors.t()}
              | {:error, term()}
      def cancel(schedule, params \\ %{}, opts \\ []) do
        path =
          Stripe.OpenApi.Path.replace_path_params(
            "/v1/subscription_schedules/{schedule}/cancel",
            [
              %{
                __struct__: OpenApiGen.Blueprint.Parameter,
                in: "path",
                name: "schedule",
                required: true,
                schema: %{
                  __struct__: OpenApiGen.Blueprint.Parameter.Schema,
                  any_of: [],
                  items: [],
                  name: "schedule",
                  properties: [],
                  title: nil,
                  type: "string"
                }
              }
            ],
            [schedule]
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

  (
    nil

    @doc "<p>Releases the subscription schedule immediately, which will stop scheduling of its phases, but leave any existing subscription in place. A schedule can only be released if its status is <code>not_started</code> or <code>active</code>. If the subscription schedule is currently associated with a subscription, releasing it will remove its <code>subscription</code> property and set the subscription’s ID to the <code>released_subscription</code> property.</p>\n\n#### Details\n\n * Method: `post`\n * Path: `/v1/subscription_schedules/{schedule}/release`\n"
    (
      @spec release(
              schedule :: binary(),
              params :: %{
                optional(:expand) => list(binary),
                optional(:preserve_cancel_date) => boolean
              },
              opts :: Keyword.t()
            ) ::
              {:ok, Stripe.SubscriptionSchedule.t()}
              | {:error, Stripe.ApiErrors.t()}
              | {:error, term()}
      def release(schedule, params \\ %{}, opts \\ []) do
        path =
          Stripe.OpenApi.Path.replace_path_params(
            "/v1/subscription_schedules/{schedule}/release",
            [
              %{
                __struct__: OpenApiGen.Blueprint.Parameter,
                in: "path",
                name: "schedule",
                required: true,
                schema: %{
                  __struct__: OpenApiGen.Blueprint.Parameter.Schema,
                  any_of: [],
                  items: [],
                  name: "schedule",
                  properties: [],
                  title: nil,
                  type: "string"
                }
              }
            ],
            [schedule]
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