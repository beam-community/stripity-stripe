defmodule Stripe.Tax.Location do
  use Stripe.Entity
  @moduledoc "Tax locations represent venues for services, tickets, or other product types."
  (
    defstruct [:address, :description, :id, :livemode, :object, :type]

    @typedoc "The `tax.location` type.\n\n  * `address` \n  * `description` A descriptive text providing additional context about the tax location. This can include information about the venue, types of events held, services available, or any relevant details for better identification (for example, \"A spacious auditorium suitable for large concerts and events.\").\n  * `id` Unique identifier for the object.\n  * `livemode` If the object exists in live mode, the value is `true`. If the object exists in test mode, the value is `false`.\n  * `object` String representing the object's type. Objects of the same type share the same value.\n  * `type` The type of tax location to be defined. Currently the only option is `performance`.\n"
    @type t :: %__MODULE__{
            address: Stripe.Address.t(),
            description: binary | nil,
            id: binary,
            livemode: boolean,
            object: binary,
            type: binary
          }
  )

  (
    @typedoc "The physical address of the tax location."
    @type address :: %{
            optional(:city) => binary | binary,
            optional(:country) => binary,
            optional(:line1) => binary | binary,
            optional(:line2) => binary | binary,
            optional(:postal_code) => binary | binary,
            optional(:state) => binary | binary
          }
  )

  (
    nil

    @doc "<p>Retrieve a list of all tax locations. Tax locations can represent the venues for services, tickets, or other product types.</p>\n\n<p>The response includes detailed information for each tax location, such as its address, type, and description.</p>\n\n<p>You can paginate through the list by using the <code>limit</code> parameter to control the number of results returned in each request.</p>\n\n#### Details\n\n * Method: `get`\n * Path: `/v1/tax/locations`\n"
    (
      @spec list(
              params :: %{
                optional(:ending_before) => binary,
                optional(:expand) => list(binary),
                optional(:limit) => integer,
                optional(:starting_after) => binary,
                optional(:type) => :performance
              },
              opts :: Keyword.t()
            ) ::
              {:ok, Stripe.List.t(Stripe.Tax.Location.t())}
              | {:error, Stripe.ApiErrors.t()}
              | {:error, term()}
      def list(params \\ %{}, opts \\ []) do
        path = Stripe.OpenApi.Path.replace_path_params("/v1/tax/locations", [], [])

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

    @doc "<p>Fetch the details of a specific tax location using its unique identifier. Use a tax location to calculate taxes based on the location of the end product, such as a performance, instead of the customer address. For more details, check the <a href=\"https://docs.stripe.com/tax/tax-for-tickets/integration-guide\">integration guide</a>.</p>\n\n#### Details\n\n * Method: `get`\n * Path: `/v1/tax/locations/{location}`\n"
    (
      @spec retrieve(
              location :: binary(),
              params :: %{optional(:expand) => list(binary)},
              opts :: Keyword.t()
            ) ::
              {:ok, Stripe.Tax.Location.t()} | {:error, Stripe.ApiErrors.t()} | {:error, term()}
      def retrieve(location, params \\ %{}, opts \\ []) do
        path =
          Stripe.OpenApi.Path.replace_path_params(
            "/v1/tax/locations/{location}",
            [
              %{
                __struct__: OpenApiGen.Blueprint.Parameter,
                in: "path",
                name: "location",
                required: true,
                schema: %{
                  __struct__: OpenApiGen.Blueprint.Parameter.Schema,
                  any_of: [],
                  items: [],
                  name: "location",
                  properties: [],
                  title: nil,
                  type: "string"
                }
              }
            ],
            [location]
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

    @doc "<p>Create a tax location to use in calculating taxes for a service, ticket, or other type of product. The resulting object contains the ID, address, type, and description of the tax location.</p>\n\n#### Details\n\n * Method: `post`\n * Path: `/v1/tax/locations`\n"
    (
      @spec create(
              params :: %{
                optional(:address) => address,
                optional(:description) => binary,
                optional(:expand) => list(binary),
                optional(:type) => :performance
              },
              opts :: Keyword.t()
            ) ::
              {:ok, Stripe.Tax.Location.t()} | {:error, Stripe.ApiErrors.t()} | {:error, term()}
      def create(params \\ %{}, opts \\ []) do
        path = Stripe.OpenApi.Path.replace_path_params("/v1/tax/locations", [], [])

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