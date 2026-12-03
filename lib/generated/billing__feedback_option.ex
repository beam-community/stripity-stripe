defmodule Stripe.Billing.FeedbackOption do
  use Stripe.Entity

  @moduledoc "A feedback option is a reason you can present to customers when they cancel a\nsubscription through the customer portal. Configure the set of options a customer\ncan choose from on a [portal configuration](/api/customer_portal/configuration).\n\nRelated guide: [Customer management](/customer-management)"
  (
    defstruct [:description, :id, :livemode, :object, :status, :status_transitions]

    @typedoc "The `billing.feedback_option` type.\n\n  * `description` An arbitrary string attached to the object. Often useful for displaying to users.\n  * `id` Unique identifier for the object.\n  * `livemode` If the object exists in live mode, the value is `true`. If the object exists in test mode, the value is `false`.\n  * `object` String representing the object's type. Objects of the same type share the same value.\n  * `status` The feedback option's status.\n  * `status_transitions` \n"
    @type t :: %__MODULE__{
            description: binary,
            id: binary,
            livemode: boolean,
            object: binary,
            status: binary,
            status_transitions: term
          }
  )

  (
    nil

    @doc "<p>Returns a list of your feedback options.</p>\n\n#### Details\n\n * Method: `get`\n * Path: `/v1/billing/feedback_options`\n"
    (
      @spec list(
              params :: %{
                optional(:ending_before) => binary,
                optional(:expand) => list(binary),
                optional(:limit) => integer,
                optional(:starting_after) => binary,
                optional(:status) => :active | :inactive
              },
              opts :: Keyword.t()
            ) ::
              {:ok, Stripe.List.t(Stripe.Billing.FeedbackOption.t())}
              | {:error, Stripe.ApiErrors.t()}
              | {:error, term()}
      def list(params \\ %{}, opts \\ []) do
        path = Stripe.OpenApi.Path.replace_path_params("/v1/billing/feedback_options", [], [])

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

    @doc "<p>Retrieves a feedback option object given an ID.</p>\n\n#### Details\n\n * Method: `get`\n * Path: `/v1/billing/feedback_options/{id}`\n"
    (
      @spec retrieve(
              id :: binary(),
              params :: %{optional(:expand) => list(binary)},
              opts :: Keyword.t()
            ) ::
              {:ok, Stripe.Billing.FeedbackOption.t()}
              | {:error, Stripe.ApiErrors.t()}
              | {:error, term()}
      def retrieve(id, params \\ %{}, opts \\ []) do
        path =
          Stripe.OpenApi.Path.replace_path_params(
            "/v1/billing/feedback_options/{id}",
            [
              %{
                __struct__: OpenApiGen.Blueprint.Parameter,
                in: "path",
                name: "id",
                required: true,
                schema: %{
                  __struct__: OpenApiGen.Blueprint.Parameter.Schema,
                  any_of: [],
                  items: [],
                  name: "id",
                  properties: [],
                  title: nil,
                  type: "string"
                }
              }
            ],
            [id]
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

    @doc "<p>Creates a new feedback option.</p>\n\n#### Details\n\n * Method: `post`\n * Path: `/v1/billing/feedback_options`\n"
    (
      @spec create(
              params :: %{optional(:description) => binary, optional(:expand) => list(binary)},
              opts :: Keyword.t()
            ) ::
              {:ok, Stripe.Billing.FeedbackOption.t()}
              | {:error, Stripe.ApiErrors.t()}
              | {:error, term()}
      def create(params \\ %{}, opts \\ []) do
        path = Stripe.OpenApi.Path.replace_path_params("/v1/billing/feedback_options", [], [])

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

    @doc "<p>Updates the description of an existing feedback option.</p>\n\n#### Details\n\n * Method: `post`\n * Path: `/v1/billing/feedback_options/{id}`\n"
    (
      @spec update(
              id :: binary(),
              params :: %{optional(:description) => binary, optional(:expand) => list(binary)},
              opts :: Keyword.t()
            ) ::
              {:ok, Stripe.Billing.FeedbackOption.t()}
              | {:error, Stripe.ApiErrors.t()}
              | {:error, term()}
      def update(id, params \\ %{}, opts \\ []) do
        path =
          Stripe.OpenApi.Path.replace_path_params(
            "/v1/billing/feedback_options/{id}",
            [
              %{
                __struct__: OpenApiGen.Blueprint.Parameter,
                in: "path",
                name: "id",
                required: true,
                schema: %{
                  __struct__: OpenApiGen.Blueprint.Parameter.Schema,
                  any_of: [],
                  items: [],
                  name: "id",
                  properties: [],
                  title: nil,
                  type: "string"
                }
              }
            ],
            [id]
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

    @doc "<p>Deactivates a feedback option. Deactivated feedback options cannot be used in portal configurations.</p>\n\n#### Details\n\n * Method: `post`\n * Path: `/v1/billing/feedback_options/{id}/deactivate`\n"
    (
      @spec deactivate(
              id :: binary(),
              params :: %{optional(:expand) => list(binary)},
              opts :: Keyword.t()
            ) ::
              {:ok, Stripe.Billing.FeedbackOption.t()}
              | {:error, Stripe.ApiErrors.t()}
              | {:error, term()}
      def deactivate(id, params \\ %{}, opts \\ []) do
        path =
          Stripe.OpenApi.Path.replace_path_params(
            "/v1/billing/feedback_options/{id}/deactivate",
            [
              %{
                __struct__: OpenApiGen.Blueprint.Parameter,
                in: "path",
                name: "id",
                required: true,
                schema: %{
                  __struct__: OpenApiGen.Blueprint.Parameter.Schema,
                  any_of: [],
                  items: [],
                  name: "id",
                  properties: [],
                  title: nil,
                  type: "string"
                }
              }
            ],
            [id]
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