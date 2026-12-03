defmodule Stripe.ProductCatalog.TrialOffer do
  use Stripe.Entity

  @moduledoc "Trial offers let you define free or paid introductory pricing for a subscription item.\nA TrialOffer specifies the price to charge during the trial, how many billing intervals\nthe trial lasts, and what price the subscription item transitions to when the trial ends.\nYou attach a TrialOffer to a subscription item\nusing `items[current_trial][trial_offer]` when creating or updating a subscription."
  (
    defstruct [:active, :duration, :end_behavior, :id, :livemode, :nickname, :object, :price]

    @typedoc "The `product_catalog.trial_offer` type.\n\n  * `active` Whether the trial offer is active. Set to false to archive the trial offer.\n  * `duration` \n  * `end_behavior` \n  * `id` Unique identifier for the object.\n  * `livemode` If the object exists in live mode, the value is `true`. If the object exists in test mode, the value is `false`.\n  * `nickname` A brief description of the trial offer, hidden from customers.\n  * `object` String representing the object's type. Objects of the same type share the same value.\n  * `price` The price during the trial offer.\n"
    @type t :: %__MODULE__{
            active: boolean,
            duration: term,
            end_behavior: term,
            id: binary,
            livemode: boolean,
            nickname: binary | nil,
            object: binary,
            price: binary | Stripe.Price.t() | Stripe.DeletedPrice.t()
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
    @typedoc "Duration of one service period of the trial."
    @type duration :: %{optional(:relative) => relative, optional(:type) => :relative}
  )

  (
    @typedoc "Define behavior that occurs at the end of the trial."
    @type end_behavior :: %{optional(:transition) => transition}
  )

  (
    @typedoc "The relative duration of the trial period computed as the number of recurring price intervals."
    @type relative :: %{optional(:iterations) => integer}
  )

  (
    @typedoc "The transition to apply when the trial offer ends."
    @type transition :: %{optional(:price) => binary}
  )

  (
    nil

    @doc "<p>Returns a list of trial offers.</p>\n\n#### Details\n\n * Method: `get`\n * Path: `/v1/product_catalog/trial_offers`\n"
    (
      @spec list(
              params :: %{
                optional(:active) => boolean,
                optional(:created) => created | integer,
                optional(:ending_before) => binary,
                optional(:expand) => list(binary),
                optional(:limit) => integer,
                optional(:prices) => list(binary),
                optional(:starting_after) => binary
              },
              opts :: Keyword.t()
            ) ::
              {:ok, Stripe.List.t(Stripe.ProductCatalog.TrialOffer.t())}
              | {:error, Stripe.ApiErrors.t()}
              | {:error, term()}
      def list(params \\ %{}, opts \\ []) do
        path = Stripe.OpenApi.Path.replace_path_params("/v1/product_catalog/trial_offers", [], [])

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

    @doc "<p>Retrieves the trial offer with the given ID.</p>\n\n#### Details\n\n * Method: `get`\n * Path: `/v1/product_catalog/trial_offers/{id}`\n"
    (
      @spec retrieve(
              id :: binary(),
              params :: %{optional(:expand) => list(binary)},
              opts :: Keyword.t()
            ) ::
              {:ok, Stripe.ProductCatalog.TrialOffer.t()}
              | {:error, Stripe.ApiErrors.t()}
              | {:error, term()}
      def retrieve(id, params \\ %{}, opts \\ []) do
        path =
          Stripe.OpenApi.Path.replace_path_params(
            "/v1/product_catalog/trial_offers/{id}",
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

    @doc "<p>Creates a trial offer.</p>\n\n#### Details\n\n * Method: `post`\n * Path: `/v1/product_catalog/trial_offers`\n"
    (
      @spec create(
              params :: %{
                optional(:active) => boolean,
                optional(:duration) => duration,
                optional(:end_behavior) => end_behavior,
                optional(:expand) => list(binary),
                optional(:nickname) => binary,
                optional(:price) => binary
              },
              opts :: Keyword.t()
            ) ::
              {:ok, Stripe.ProductCatalog.TrialOffer.t()}
              | {:error, Stripe.ApiErrors.t()}
              | {:error, term()}
      def create(params \\ %{}, opts \\ []) do
        path = Stripe.OpenApi.Path.replace_path_params("/v1/product_catalog/trial_offers", [], [])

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

    @doc "<p>Updates the specified trial offer by setting the values of the parameters passed. Any parameters not provided are left unchanged.</p>\n\n#### Details\n\n * Method: `post`\n * Path: `/v1/product_catalog/trial_offers/{id}`\n"
    (
      @spec update(
              id :: binary(),
              params :: %{optional(:active) => boolean, optional(:expand) => list(binary)},
              opts :: Keyword.t()
            ) ::
              {:ok, Stripe.ProductCatalog.TrialOffer.t()}
              | {:error, Stripe.ApiErrors.t()}
              | {:error, term()}
      def update(id, params \\ %{}, opts \\ []) do
        path =
          Stripe.OpenApi.Path.replace_path_params(
            "/v1/product_catalog/trial_offers/{id}",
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