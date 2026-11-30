defmodule Stripe.Apps.Install do
  use Stripe.Entity

  @moduledoc "An app install represents a Stripe App that is installed on an account. It reports the permissions,\ncontent security policy entries, and endpoints that the installing account has authorized, along with any\nthat the app's latest version requests but the account has not authorized yet. Use the Install API to\ninstall, reauthorize, and uninstall apps, and to check the state of existing installs."
  (
    defstruct [
      :account,
      :app,
      :approval_required,
      :auth_code,
      :channel,
      :content_security_policy_granted,
      :content_security_policy_pending,
      :created,
      :created_by,
      :endpoints_granted,
      :endpoints_pending,
      :id,
      :livemode,
      :object,
      :permissions_granted,
      :permissions_pending,
      :status
    ]

    @typedoc "The `apps.install` type.\n\n  * `account` The ID of the account that the app install belongs to.\n  * `app` The ID of the app installed.\n  * `approval_required` Whether the installer must authorize pending permissions, content security policy entries, or endpoints. For private apps, `approval_required` stays `false`; creating or reauthorizing the install through the API installs the newest completed upload and grants its permissions.\n  * `auth_code` The authorization code for an oauth app install.\n  * `channel` The distribution channel associated with the app install.\n  * `content_security_policy_granted` \n  * `content_security_policy_pending` \n  * `created` Time at which the object was created. Measured in seconds since the Unix epoch.\n  * `created_by` The ID of the embedding platform that created the install, if applicable.\n  * `endpoints_granted` The endpoint URLs authorized by the installer.\n  * `endpoints_pending` The endpoint URLs requested by the latest app version that the installer has not authorized.\n  * `id` Unique identifier for the object.\n  * `livemode` If the object exists in live mode, the value is `true`. If the object exists in test mode, the value is `false`.\n  * `object` String representing the object's type. Objects of the same type share the same value.\n  * `permissions_granted` The permissions authorized by the installer.\n  * `permissions_pending` The permissions requested by the latest app version that the installer has not authorized.\n  * `status` The status of the app install.\n"
    @type t :: %__MODULE__{
            account: binary,
            app: binary,
            approval_required: boolean,
            auth_code: binary | nil,
            channel: binary,
            content_security_policy_granted: term,
            content_security_policy_pending: term,
            created: integer,
            created_by: binary | nil,
            endpoints_granted: term,
            endpoints_pending: term,
            id: binary,
            livemode: boolean,
            object: binary,
            permissions_granted: term,
            permissions_pending: term,
            status: binary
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

    @doc "<p>Returns a list of app installs. An app developer filtering by its own app with its own key sees that app’s installs across the accounts that installed it. An app developer acting on a connected account through <code>Stripe-Account</code> and filtering by its app sees that account’s installs of the app, and an embedding platform acting on a connected account sees only the installs it created there. Other callers see the installs on their own account. A live key lists live installs and a test key lists test installs; the key of an app’s managed sandbox filtering by <code>app</code> lists that app’s installs across every sandbox, and also that app’s legacy test mode installs when the developer has no legacy test mode.</p>\n\n#### Details\n\n * Method: `get`\n * Path: `/v1/apps/installs`\n"
    (
      @spec list(
              params :: %{
                optional(:account) => binary,
                optional(:app) => binary,
                optional(:approval_required) => boolean,
                optional(:channel) => :private_live | :private_test | :public | :testing,
                optional(:created) => created | integer,
                optional(:created_by) => binary,
                optional(:ending_before) => binary,
                optional(:expand) => list(binary),
                optional(:limit) => integer,
                optional(:starting_after) => binary,
                optional(:status) =>
                  :install_failed | :installed | :installing | :uninstall_failed | :uninstalling
              },
              opts :: Keyword.t()
            ) ::
              {:ok, Stripe.List.t(Stripe.Apps.Install.t())}
              | {:error, Stripe.ApiErrors.t()}
              | {:error, term()}
      def list(params \\ %{}, opts \\ []) do
        path = Stripe.OpenApi.Path.replace_path_params("/v1/apps/installs", [], [])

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

    @doc "<p>Retrieves an app install. The installing account, the app’s developer (with the keys of the account that owns the app or of the app’s managed sandbox), and the embedding platform that created the install can retrieve it.</p>\n\n#### Details\n\n * Method: `get`\n * Path: `/v1/apps/installs/{id}`\n"
    (
      @spec retrieve(
              id :: binary(),
              params :: %{optional(:expand) => list(binary)},
              opts :: Keyword.t()
            ) ::
              {:ok, Stripe.Apps.Install.t()} | {:error, Stripe.ApiErrors.t()} | {:error, term()}
      def retrieve(id, params \\ %{}, opts \\ []) do
        path =
          Stripe.OpenApi.Path.replace_path_params(
            "/v1/apps/installs/{id}",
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

    @doc "<p>Creates an app install. An account installs its own private app with its own key; public and testing installs are made from the Dashboard. An app developer acting on a connected account through <code>Stripe-Account</code> installs or reinstalls its app there, and an embedding platform can do the same once the app’s developer approves its request to embed the app and the platform has accepted the Embedding Platform Terms and Conditions in the Dashboard. For a private app, creating an install installs the newest completed upload; when that version is already installed with nothing pending, the existing install is returned.</p>\n\n#### Details\n\n * Method: `post`\n * Path: `/v1/apps/installs`\n"
    (
      @spec create(
              params :: %{
                optional(:app) => binary,
                optional(:channel) => :private_live | :private_test | :public | :testing,
                optional(:code_challenge) => binary,
                optional(:code_challenge_method) => binary,
                optional(:expand) => list(binary)
              },
              opts :: Keyword.t()
            ) ::
              {:ok, Stripe.Apps.Install.t()} | {:error, Stripe.ApiErrors.t()} | {:error, term()}
      def create(params \\ %{}, opts \\ []) do
        path = Stripe.OpenApi.Path.replace_path_params("/v1/apps/installs", [], [])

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

    @doc "<p>Reauthorizes an app install. The installer grants the permissions, content security policy entries, and endpoints that the version being installed requests. An account reauthorizes its own installs on any channel with its own key, which grants all of that access, so only give <code>app_install_write</code> to keys that may approve an app’s access. App developers and embedding platforms reauthorize installs on connected accounts through <code>Stripe-Account</code>. An app developer can’t grant new access. An embedding platform can grant new access only once the app’s developer approves its request to embed the app. For private apps, the version being installed is the newest completed upload.</p>\n\n#### Details\n\n * Method: `post`\n * Path: `/v1/apps/installs/{id}`\n"
    (
      @spec update(
              id :: binary(),
              params :: %{optional(:expand) => list(binary)},
              opts :: Keyword.t()
            ) ::
              {:ok, Stripe.Apps.Install.t()} | {:error, Stripe.ApiErrors.t()} | {:error, term()}
      def update(id, params \\ %{}, opts \\ []) do
        path =
          Stripe.OpenApi.Path.replace_path_params(
            "/v1/apps/installs/{id}",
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

    @doc "<p>Uninstalls an app from the account that installed it.</p>\n\n#### Details\n\n * Method: `post`\n * Path: `/v1/apps/installs/{id}/uninstall`\n"
    (
      @spec uninstall(
              id :: binary(),
              params :: %{optional(:expand) => list(binary)},
              opts :: Keyword.t()
            ) ::
              {:ok, Stripe.Apps.Install.t()} | {:error, Stripe.ApiErrors.t()} | {:error, term()}
      def uninstall(id, params \\ %{}, opts \\ []) do
        path =
          Stripe.OpenApi.Path.replace_path_params(
            "/v1/apps/installs/{id}/uninstall",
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