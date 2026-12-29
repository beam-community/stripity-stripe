defmodule Stripe.Radar.PaymentEvaluation do
  use Stripe.Entity

  @moduledoc "Payment Evaluations represent the risk lifecycle of an externally processed payment. It includes the Radar risk score from Stripe, payment outcome taken by the merchant or processor, and any post transaction events, such as refunds or disputes. See the [Radar API guide](/radar/multiprocessor) for integration steps."
  (
    defstruct [
      :client_device_metadata_details,
      :created_at,
      :customer_details,
      :events,
      :id,
      :livemode,
      :metadata,
      :object,
      :outcome,
      :payment_details,
      :recommended_action,
      :signals
    ]

    @typedoc "The `radar.payment_evaluation` type.\n\n  * `client_device_metadata_details` \n  * `created_at` Time at which the object was created. Measured in seconds since the Unix epoch.\n  * `customer_details` \n  * `events` Event information associated with the payment evaluation, such as refunds, dispute, early fraud warnings, or user interventions.\n  * `id` Unique identifier for the object.\n  * `livemode` If the object exists in live mode, the value is `true`. If the object exists in test mode, the value is `false`.\n  * `metadata` Set of [key-value pairs](https://docs.stripe.com/api/metadata) that you can attach to an object. This can be useful for storing additional information about the object in a structured format.\n  * `object` String representing the object's type. Objects of the same type share the same value.\n  * `outcome` Indicates the final outcome for the payment evaluation.\n  * `payment_details` \n  * `recommended_action` Recommended action for this payment based on its evaluated signals and rules.\n  * `signals` \n"
    @type t :: %__MODULE__{
            client_device_metadata_details: term,
            created_at: integer,
            customer_details: term,
            events: term,
            id: binary,
            livemode: boolean,
            metadata: term | nil,
            object: binary,
            outcome: term | nil,
            payment_details: term,
            recommended_action: binary,
            signals: term
          }
  )

  (
    @typedoc "Billing address."
    @type address :: %{
            optional(:city) => binary,
            optional(:country) => binary,
            optional(:line1) => binary,
            optional(:line2) => binary,
            optional(:postal_code) => binary,
            optional(:state) => binary
          }
  )

  (
    @typedoc "Billing information associated with the payment evaluation."
    @type billing_details :: %{
            optional(:address) => address,
            optional(:email) => binary,
            optional(:name) => binary,
            optional(:phone) => binary
          }
  )

  (
    @typedoc "Describes card money movement details."
    @type card :: %{
            optional(:customer_presence) => :off_session | :on_session,
            optional(:payment_type) => :one_off | :recurring | :setup_one_off | :setup_recurring
          }
  )

  (
    @typedoc "Details about the Client Device Metadata to associate with the payment evaluation."
    @type client_device_metadata_details :: %{optional(:radar_session) => binary}
  )

  (
    @typedoc "Details about the customer associated with the payment evaluation."
    @type customer_details :: %{
            optional(:customer) => binary,
            optional(:customer_account) => binary,
            optional(:email) => binary,
            optional(:name) => binary,
            optional(:phone) => binary
          }
  )

  (
    @typedoc "Details about the payment's customer presence and type."
    @type money_movement_details :: %{
            optional(:card) => card,
            optional(:money_movement_type) => :card
          }
  )

  (
    @typedoc "Details about the payment."
    @type payment_details :: %{
            optional(:amount) => integer,
            optional(:currency) => binary,
            optional(:description) => binary,
            optional(:money_movement_details) => money_movement_details,
            optional(:payment_method_details) => payment_method_details,
            optional(:shipping_details) => shipping_details,
            optional(:statement_descriptor) => binary
          }
  )

  (
    @typedoc "Details about the payment method to use for the payment."
    @type payment_method_details :: %{
            optional(:billing_details) => billing_details,
            optional(:payment_method) => binary
          }
  )

  (
    @typedoc "Shipping details for the payment evaluation."
    @type shipping_details :: %{
            optional(:address) => address,
            optional(:name) => binary,
            optional(:phone) => binary
          }
  )

  (
    nil

    @doc "<p>Request a Radar API fraud risk score from Stripe for a payment before sending it for external processor authorization.</p>\n\n#### Details\n\n * Method: `post`\n * Path: `/v1/radar/payment_evaluations`\n"
    (
      @spec create(
              params :: %{
                optional(:client_device_metadata_details) => client_device_metadata_details,
                optional(:customer_details) => customer_details,
                optional(:expand) => list(binary),
                optional(:metadata) => %{optional(binary) => binary},
                optional(:payment_details) => payment_details
              },
              opts :: Keyword.t()
            ) ::
              {:ok, Stripe.Radar.PaymentEvaluation.t()}
              | {:error, Stripe.ApiErrors.t()}
              | {:error, term()}
      def create(params \\ %{}, opts \\ []) do
        path = Stripe.OpenApi.Path.replace_path_params("/v1/radar/payment_evaluations", [], [])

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