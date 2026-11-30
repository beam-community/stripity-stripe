defmodule Stripe.ThreeDSecure.Authentication do
  use Stripe.Entity

  @moduledoc "The Standalone 3DS API allows you to run EMV 3D Secure (3DS) authentication using Stripe while authorizing the payment with any PSP.\n\nRelated guide: [Standalone 3DS](/payments/3d-secure/standalone-3d-secure)"
  (
    defstruct [
      :acquirer_details,
      :amount,
      :challenge_url,
      :channel,
      :created,
      :currency,
      :directory_server,
      :fingerprinting_url,
      :flow_preference,
      :future_usage,
      :id,
      :livemode,
      :message_category,
      :metadata,
      :object,
      :outcome,
      :outcome_details,
      :payment_method,
      :reason,
      :shipping_address,
      :status
    ]

    @typedoc "The `three_d_secure.authentication` type.\n\n  * `acquirer_details` \n  * `amount` The amount for this 3DS Authentication.\n  * `challenge_url` The URL for presenting a challenge to your cardholder, present if status is requires_challenge.\n  * `channel` \n  * `created` Time at which the object was created. Measured in seconds since the Unix epoch.\n  * `currency` Three-letter [ISO currency code](https://www.iso.org/iso-4217-currency-codes.html), in lowercase. Must be a [supported currency](https://stripe.com/docs/currencies).\n  * `directory_server` The 3DS directory server with which this 3DS Authentication was processed.\n  * `fingerprinting_url` The URL for performing issuer fingerprinting, present if fingerprinting is supported for the given payment method.\n  * `flow_preference` \n  * `future_usage` \n  * `id` Unique identifier for the object.\n  * `livemode` If the object exists in live mode, the value is `true`. If the object exists in test mode, the value is `false`.\n  * `message_category` Indicates whether this 3DS Authentication is being performed for a payment or non-payment use case.\n  * `metadata` Set of [key-value pairs](https://docs.stripe.com/api/metadata) that you can attach to an object. This can be useful for storing additional information about the object in a structured format.\n  * `object` String representing the object's type. Objects of the same type share the same value.\n  * `outcome` The outcome of this 3DS Authentication.\n  * `outcome_details` \n  * `payment_method` ID of the payment method (a PaymentMethod object) to attach to this 3DS Authentication.\n  * `reason` The reason for invoking this 3DS Authentication.\n  * `shipping_address` \n  * `status` Status of this Authentication.\n"
    @type t :: %__MODULE__{
            acquirer_details: term,
            amount: integer,
            challenge_url: binary,
            channel: term,
            created: integer,
            currency: binary,
            directory_server: binary,
            fingerprinting_url: binary,
            flow_preference: term,
            future_usage: term,
            id: binary,
            livemode: boolean,
            message_category: binary,
            metadata: term | nil,
            object: binary,
            outcome: binary,
            outcome_details: term,
            payment_method: binary | Stripe.PaymentMethod.t(),
            reason: binary,
            shipping_address: term,
            status: binary
          }
  )

  (
    @typedoc "Contains additional details about the acquirer for this 3DS Authentication.\n\nRefer to the [Pass acquirer details and directory server section of the standalone 3DS guide](/payments/3d-secure/standalone-3d-secure#pass-acquirer-details-and-directory-server) for more information."
    @type acquirer_details :: %{
            optional(:acquirer_bin) => binary,
            optional(:acquirer_country) => binary,
            optional(:acquirer_merchant_id) => binary,
            optional(:mcc) => binary,
            optional(:merchant_name) => binary,
            optional(:requestor_id) => binary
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
    @typedoc "Billing information associated with the PaymentMethod that may be used or required by particular types of payment methods."
    @type billing_details :: %{
            optional(:address) => address,
            optional(:email) => binary,
            optional(:name) => binary,
            optional(:phone) => binary
          }
  )

  (
    @typedoc "Contains additional details about the browser details you collected."
    @type browser :: %{
            optional(:accept_header) => binary,
            optional(:color_depth) => integer,
            optional(:device_id) => binary,
            optional(:ip_address) => binary,
            optional(:java_enabled) => boolean,
            optional(:javascript_enabled) => boolean,
            optional(:language) => binary,
            optional(:screen_height) => integer,
            optional(:screen_width) => integer,
            optional(:timezone_offset) => integer,
            optional(:user_agent) => binary
          }
  )

  (
    @typedoc nil
    @type card :: %{
            optional(:cvc) => binary,
            optional(:exp_month) => integer,
            optional(:exp_year) => integer,
            optional(:number) => binary
          }
  )

  (
    @typedoc "Contains additional details about your challenge flow preference for this 3DS Authentication."
    @type challenge :: %{optional(:type) => :mandated | :preferred}
  )

  (
    @typedoc "Contains additional details on the channel used for this 3DS Authentication."
    @type channel :: %{
            optional(:browser) => browser,
            optional(:three_r_i) => three_r_i,
            optional(:type) => :browser | :three_r_i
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
    @typedoc "Contains additional details about your data share only flow preference for this 3DS Authentication."
    @type data_share :: %{optional(:type) => :ds_specific | :emv_standard}
  )

  (
    @typedoc "Information about the expiry of the future usage of this authentication."
    @type expiry :: %{optional(:date) => binary, optional(:type) => :date | :never}
  )

  (
    @typedoc "Contains additional details on your flow preference for this 3DS Authentication.\n\nRefer to the [Specify a flow preference section of the standalone 3DS guide](/payments/3d-secure/standalone-3d-secure#specify-a-flow-preference) for more information."
    @type flow_preference :: %{
            optional(:challenge) => challenge,
            optional(:data_share) => data_share,
            optional(:frictionless) => frictionless,
            optional(:type) => :challenge | :data_share | :frictionless
          }
  )

  (
    @typedoc "Contains additional details about your frictionless flow preference for this 3DS Authentication."
    @type frictionless :: %{optional(:type) => :low_risk | :none}
  )

  (
    @typedoc "Contains information about future usage of this 3DS Authentication"
    @type future_usage :: %{
            optional(:installment) => installment,
            optional(:recurring) => recurring,
            optional(:type) => :card_on_file | :installment | :recurring
          }
  )

  (
    @typedoc "Parameters related to an installment payment."
    @type installment :: %{
            optional(:amount) => integer,
            optional(:expiry) => expiry,
            optional(:interval) => :day,
            optional(:interval_count) => integer,
            optional(:number) => integer
          }
  )

  (
    @typedoc "Hash used to generate the PaymentMethod to be used for this Authentication. This is mutually exclusive with the `payment_method` parameter."
    @type payment_method_data :: %{
            optional(:billing_details) => billing_details,
            optional(:card) => card | card,
            optional(:type) => :card
          }
  )

  (
    @typedoc "Parameters related to a recurring payment."
    @type recurring :: %{
            optional(:amount) => integer,
            optional(:expiry) => expiry,
            optional(:interval) => :day,
            optional(:interval_count) => integer
          }
  )

  (
    @typedoc "The shipping address requested by the cardholder. You should try to include as complete address information as possible."
    @type shipping_address :: %{
            optional(:city) => binary,
            optional(:country) => binary,
            optional(:line1) => binary,
            optional(:line2) => binary,
            optional(:postal_code) => binary,
            optional(:state) => binary
          }
  )

  (
    @typedoc "Contains additional details about the 3DS Requestor Initiated (3RI) channel."
    @type three_r_i :: %{
            optional(:previous_authentication) => binary,
            optional(:type) => :delayed_shipment | :other_payment | :recurring | :split_shipment
          }
  )

  (
    nil

    @doc "<p>Returns a list of 3D Secure Authentications.</p>\n\n#### Details\n\n * Method: `get`\n * Path: `/v1/three_d_secure/authentications`\n"
    (
      @spec list(
              params :: %{
                optional(:created) => created | integer,
                optional(:ending_before) => binary,
                optional(:expand) => list(binary),
                optional(:limit) => integer,
                optional(:starting_after) => binary,
                optional(:status) =>
                  :canceled
                  | :error
                  | :failed
                  | :requires_challenge
                  | :requires_submission
                  | :succeeded
              },
              opts :: Keyword.t()
            ) ::
              {:ok, Stripe.List.t(Stripe.ThreeDSecure.Authentication.t())}
              | {:error, Stripe.ApiErrors.t()}
              | {:error, term()}
      def list(params \\ %{}, opts \\ []) do
        path =
          Stripe.OpenApi.Path.replace_path_params("/v1/three_d_secure/authentications", [], [])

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

    @doc "<p>This endpoint retrieves a 3DS Authentication.</p>\n\n#### Details\n\n * Method: `get`\n * Path: `/v1/three_d_secure/authentications/{authentication}`\n"
    (
      @spec retrieve(
              authentication :: binary(),
              params :: %{optional(:expand) => list(binary)},
              opts :: Keyword.t()
            ) ::
              {:ok, Stripe.ThreeDSecure.Authentication.t()}
              | {:error, Stripe.ApiErrors.t()}
              | {:error, term()}
      def retrieve(authentication, params \\ %{}, opts \\ []) do
        path =
          Stripe.OpenApi.Path.replace_path_params(
            "/v1/three_d_secure/authentications/{authentication}",
            [
              %{
                __struct__: OpenApiGen.Blueprint.Parameter,
                in: "path",
                name: "authentication",
                required: true,
                schema: %{
                  __struct__: OpenApiGen.Blueprint.Parameter.Schema,
                  any_of: [],
                  items: [],
                  name: "authentication",
                  properties: [],
                  title: nil,
                  type: "string"
                }
              }
            ],
            [authentication]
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

    @doc "<p>This endpoint creates a 3DS Authentication. Refer to the <a href=\"/payments/3d-secure/standalone-3d-secure#create-a-3ds-authentication-object\">Create a 3DS Authentication object section of the Standalone 3DS guide</a> for more information.</p>\n\n<p>You can pass the submit parameter to automatically submit the 3DS Authentication object when you create it. Refer to the <a href=\"/payments/3d-secure/standalone-3d-secure#submit-at-creation\">Submit at creation section of the Standalone 3DS guide</a> for more information.</p>\n\n#### Details\n\n * Method: `post`\n * Path: `/v1/three_d_secure/authentications`\n"
    (
      @spec create(
              params :: %{
                optional(:acquirer_details) => acquirer_details,
                optional(:amount) => integer,
                optional(:channel) => channel,
                optional(:currency) => binary,
                optional(:directory_server) =>
                  :american_express | :cartes_bancaires | :discover | :mastercard | :visa,
                optional(:expand) => list(binary),
                optional(:flow_preference) => flow_preference,
                optional(:future_usage) => future_usage,
                optional(:message_category) =>
                  :non_payment_authentication | :payment_authentication,
                optional(:metadata) => %{optional(binary) => binary} | binary,
                optional(:payment_method) => binary,
                optional(:payment_method_data) => payment_method_data,
                optional(:reason) =>
                  :cardholder_authentication
                  | :issuer_requested
                  | :liability_shift
                  | :processing_costs
                  | :regulatory_compliance,
                optional(:shipping_address) => shipping_address,
                optional(:submit) => :always | :if_fingerprinting_not_supported | :never
              },
              opts :: Keyword.t()
            ) ::
              {:ok, Stripe.ThreeDSecure.Authentication.t()}
              | {:error, Stripe.ApiErrors.t()}
              | {:error, term()}
      def create(params \\ %{}, opts \\ []) do
        path =
          Stripe.OpenApi.Path.replace_path_params("/v1/three_d_secure/authentications", [], [])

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

    @doc "<p>This endpoint cancels a 3DS Authentication. You can cancel a 3DS Authentication object when it’s in a non-final status:\n<code>requires_submission</code> or <code>requires_challenge</code>.</p>\n\n#### Details\n\n * Method: `post`\n * Path: `/v1/three_d_secure/authentications/{authentication}/cancel`\n"
    (
      @spec cancel(
              authentication :: binary(),
              params :: %{
                optional(:expand) => list(binary),
                optional(:metadata) => %{optional(binary) => binary} | binary
              },
              opts :: Keyword.t()
            ) ::
              {:ok, Stripe.ThreeDSecure.Authentication.t()}
              | {:error, Stripe.ApiErrors.t()}
              | {:error, term()}
      def cancel(authentication, params \\ %{}, opts \\ []) do
        path =
          Stripe.OpenApi.Path.replace_path_params(
            "/v1/three_d_secure/authentications/{authentication}/cancel",
            [
              %{
                __struct__: OpenApiGen.Blueprint.Parameter,
                in: "path",
                name: "authentication",
                required: true,
                schema: %{
                  __struct__: OpenApiGen.Blueprint.Parameter.Schema,
                  any_of: [],
                  items: [],
                  name: "authentication",
                  properties: [],
                  title: nil,
                  type: "string"
                }
              }
            ],
            [authentication]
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

    @doc "<p>This endpoint submits a 3DS Authentication. You can submit a 3DS Authentication object when it has status <code>requires_submission</code>. Refer to the <a href=\"/payments/3d-secure/standalone-3d-secure#submit-the-3ds-authentication-object\">Submit the 3DS Authentication object section of the Standalone 3DS guide</a> for more information.</p>\n\n#### Details\n\n * Method: `post`\n * Path: `/v1/three_d_secure/authentications/{authentication}/submit`\n"
    (
      @spec submit(
              authentication :: binary(),
              params :: %{
                optional(:expand) => list(binary),
                optional(:fingerprinting_result) => binary,
                optional(:metadata) => %{optional(binary) => binary} | binary
              },
              opts :: Keyword.t()
            ) ::
              {:ok, Stripe.ThreeDSecure.Authentication.t()}
              | {:error, Stripe.ApiErrors.t()}
              | {:error, term()}
      def submit(authentication, params \\ %{}, opts \\ []) do
        path =
          Stripe.OpenApi.Path.replace_path_params(
            "/v1/three_d_secure/authentications/{authentication}/submit",
            [
              %{
                __struct__: OpenApiGen.Blueprint.Parameter,
                in: "path",
                name: "authentication",
                required: true,
                schema: %{
                  __struct__: OpenApiGen.Blueprint.Parameter.Schema,
                  any_of: [],
                  items: [],
                  name: "authentication",
                  properties: [],
                  title: nil,
                  type: "string"
                }
              }
            ],
            [authentication]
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