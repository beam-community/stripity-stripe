defmodule Stripe.TaxId do
  use Stripe.Entity

  @moduledoc "You can add one or multiple tax IDs to a [customer](https://stripe.com/docs/api/customers) or account.\nCustomer and account tax IDs get displayed on related invoices and credit notes.\n\nRelated guides: [Customer tax identification numbers](https://stripe.com/docs/billing/taxes/tax-ids), [Account tax IDs](https://stripe.com/docs/invoicing/connect#account-tax-ids)"
  (
    defstruct [
      :country,
      :created,
      :customer,
      :id,
      :livemode,
      :object,
      :owner,
      :type,
      :value,
      :verification
    ]

    @typedoc "The `tax_id` type.\n\n  * `country` Two-letter ISO code representing the country of the tax ID.\n  * `created` Time at which the object was created. Measured in seconds since the Unix epoch.\n  * `customer` ID of the customer.\n  * `id` Unique identifier for the object.\n  * `livemode` Has the value `true` if the object exists in live mode or the value `false` if the object exists in test mode.\n  * `object` String representing the object's type. Objects of the same type share the same value.\n  * `owner` The account or customer the tax ID belongs to.\n  * `type` Type of the tax ID, one of `ad_nrt`, `ae_trn`, `al_tin`, `am_tin`, `ao_tin`, `ar_cuit`, `au_abn`, `au_arn`, `aw_tin`, `az_tin`, `ba_tin`, `bb_tin`, `bd_bin`, `bf_ifu`, `bg_uic`, `bh_vat`, `bj_ifu`, `bo_tin`, `br_cnpj`, `br_cpf`, `bs_tin`, `by_tin`, `ca_bn`, `ca_gst_hst`, `ca_pst_bc`, `ca_pst_mb`, `ca_pst_sk`, `ca_qst`, `cd_nif`, `ch_uid`, `ch_vat`, `cl_tin`, `cm_niu`, `cn_tin`, `co_nit`, `cr_tin`, `cv_nif`, `de_stn`, `do_rcn`, `ec_ruc`, `eg_tin`, `es_cif`, `et_tin`, `eu_oss_vat`, `eu_vat`, `gb_vat`, `ge_vat`, `gn_nif`, `hk_br`, `hr_oib`, `hu_tin`, `id_npwp`, `il_vat`, `in_gst`, `is_vat`, `jp_cn`, `jp_rn`, `jp_trn`, `ke_pin`, `kg_tin`, `kh_tin`, `kr_brn`, `kz_bin`, `la_tin`, `li_uid`, `li_vat`, `ma_vat`, `md_vat`, `me_pib`, `mk_vat`, `mr_nif`, `mx_rfc`, `my_frp`, `my_itn`, `my_sst`, `ng_tin`, `no_vat`, `no_voec`, `np_pan`, `nz_gst`, `om_vat`, `pe_ruc`, `ph_tin`, `ro_tin`, `rs_pib`, `ru_inn`, `ru_kpp`, `sa_vat`, `sg_gst`, `sg_uen`, `si_tin`, `sn_ninea`, `sr_fin`, `sv_nit`, `th_vat`, `tj_tin`, `tr_tin`, `tw_vat`, `tz_vat`, `ua_vat`, `ug_tin`, `us_ein`, `uy_ruc`, `uz_tin`, `uz_vat`, `ve_rif`, `vn_tin`, `za_vat`, `zm_tin`, or `zw_tin`. Note that some legacy tax IDs have type `unknown`\n  * `value` Value of the tax ID.\n  * `verification` Tax ID verification information.\n"
    @type t :: %__MODULE__{
            country: binary | nil,
            created: integer,
            customer: (binary | Stripe.Customer.t()) | nil,
            id: binary,
            livemode: boolean,
            object: binary,
            owner: term | nil,
            type: binary,
            value: binary,
            verification: term | nil
          }
  )

  (
    @typedoc nil
    @type owner :: %{
            optional(:account) => binary,
            optional(:customer) => binary,
            optional(:type) => :account | :application | :customer | :self
          }
  )

  (
    nil

    @doc "<p>Deletes an existing <code>tax_id</code> object.</p>\n\n#### Details\n\n * Method: `delete`\n * Path: `/v1/customers/{customer}/tax_ids/{id}`\n"
    (
      @spec delete(customer :: binary(), id :: binary(), opts :: Keyword.t()) ::
              {:ok, Stripe.DeletedTaxId.t()} | {:error, Stripe.ApiErrors.t()} | {:error, term()}
      def delete(customer, id, opts \\ []) do
        path =
          Stripe.OpenApi.Path.replace_path_params(
            "/v1/customers/{customer}/tax_ids/{id}",
            [
              %{
                __struct__: OpenApiGen.Blueprint.Parameter,
                in: "path",
                name: "customer",
                required: true,
                schema: %{
                  __struct__: OpenApiGen.Blueprint.Parameter.Schema,
                  any_of: [],
                  items: [],
                  name: "customer",
                  properties: [],
                  title: nil,
                  type: "string"
                }
              },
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
            [customer, id]
          )

        Stripe.Request.new_request(opts)
        |> Stripe.Request.put_endpoint(path)
        |> Stripe.Request.put_method(:delete)
        |> Stripe.Request.make_request()
      end
    )
  )

  (
    nil

    @doc "<p>Deletes an existing account or customer <code>tax_id</code> object.</p>\n\n#### Details\n\n * Method: `delete`\n * Path: `/v1/tax_ids/{id}`\n"
    (
      @spec delete_by_id(id :: binary(), opts :: Keyword.t()) ::
              {:ok, Stripe.DeletedTaxId.t()} | {:error, Stripe.ApiErrors.t()} | {:error, term()}
      def delete_by_id(id, opts \\ []) do
        path =
          Stripe.OpenApi.Path.replace_path_params(
            "/v1/tax_ids/{id}",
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
        |> Stripe.Request.put_method(:delete)
        |> Stripe.Request.make_request()
      end
    )
  )

  (
    nil

    @doc "<p>Returns a list of tax IDs for a customer.</p>\n\n#### Details\n\n * Method: `get`\n * Path: `/v1/customers/{customer}/tax_ids`\n"
    (
      @spec list(
              customer :: binary(),
              params :: %{
                optional(:ending_before) => binary,
                optional(:expand) => list(binary),
                optional(:limit) => integer,
                optional(:starting_after) => binary
              },
              opts :: Keyword.t()
            ) ::
              {:ok, Stripe.List.t(Stripe.TaxId.t())}
              | {:error, Stripe.ApiErrors.t()}
              | {:error, term()}
      def list(customer, params \\ %{}, opts \\ []) do
        path =
          Stripe.OpenApi.Path.replace_path_params(
            "/v1/customers/{customer}/tax_ids",
            [
              %{
                __struct__: OpenApiGen.Blueprint.Parameter,
                in: "path",
                name: "customer",
                required: true,
                schema: %{
                  __struct__: OpenApiGen.Blueprint.Parameter.Schema,
                  any_of: [],
                  items: [],
                  name: "customer",
                  properties: [],
                  title: nil,
                  type: "string"
                }
              }
            ],
            [customer]
          )

        Stripe.Request.new_request(opts)
        |> Stripe.Request.put_endpoint(path)
        |> Stripe.Request.put_params(params)
        |> Stripe.Request.put_method(:get)
        |> Stripe.Request.make_request()
      end
    )
  )

  (
    nil

    @doc "<p>Retrieves the <code>tax_id</code> object with the given identifier.</p>\n\n#### Details\n\n * Method: `get`\n * Path: `/v1/customers/{customer}/tax_ids/{id}`\n"
    (
      @spec retrieve(
              customer :: binary(),
              id :: binary(),
              params :: %{optional(:expand) => list(binary)},
              opts :: Keyword.t()
            ) :: {:ok, Stripe.TaxId.t()} | {:error, Stripe.ApiErrors.t()} | {:error, term()}
      def retrieve(customer, id, params \\ %{}, opts \\ []) do
        path =
          Stripe.OpenApi.Path.replace_path_params(
            "/v1/customers/{customer}/tax_ids/{id}",
            [
              %{
                __struct__: OpenApiGen.Blueprint.Parameter,
                in: "path",
                name: "customer",
                required: true,
                schema: %{
                  __struct__: OpenApiGen.Blueprint.Parameter.Schema,
                  any_of: [],
                  items: [],
                  name: "customer",
                  properties: [],
                  title: nil,
                  type: "string"
                }
              },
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
            [customer, id]
          )

        Stripe.Request.new_request(opts)
        |> Stripe.Request.put_endpoint(path)
        |> Stripe.Request.put_params(params)
        |> Stripe.Request.put_method(:get)
        |> Stripe.Request.make_request()
      end
    )
  )

  (
    nil

    @doc "<p>Returns a list of tax IDs.</p>\n\n#### Details\n\n * Method: `get`\n * Path: `/v1/tax_ids`\n"
    (
      @spec list_all(
              params :: %{
                optional(:ending_before) => binary,
                optional(:expand) => list(binary),
                optional(:limit) => integer,
                optional(:owner) => owner,
                optional(:starting_after) => binary
              },
              opts :: Keyword.t()
            ) ::
              {:ok, Stripe.List.t(Stripe.TaxId.t())}
              | {:error, Stripe.ApiErrors.t()}
              | {:error, term()}
      def list_all(params \\ %{}, opts \\ []) do
        path = Stripe.OpenApi.Path.replace_path_params("/v1/tax_ids", [], [])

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

    @doc "<p>Retrieves an account or customer <code>tax_id</code> object.</p>\n\n#### Details\n\n * Method: `get`\n * Path: `/v1/tax_ids/{id}`\n"
    (
      @spec retrieve_by_id(
              id :: binary(),
              params :: %{optional(:expand) => list(binary)},
              opts :: Keyword.t()
            ) :: {:ok, Stripe.TaxId.t()} | {:error, Stripe.ApiErrors.t()} | {:error, term()}
      def retrieve_by_id(id, params \\ %{}, opts \\ []) do
        path =
          Stripe.OpenApi.Path.replace_path_params(
            "/v1/tax_ids/{id}",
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

    @doc "<p>Creates a new <code>tax_id</code> object for a customer.</p>\n\n#### Details\n\n * Method: `post`\n * Path: `/v1/customers/{customer}/tax_ids`\n"
    (
      @spec create(
              customer :: binary(),
              params :: %{
                optional(:expand) => list(binary),
                optional(:type) =>
                  :ad_nrt
                  | :ae_trn
                  | :al_tin
                  | :am_tin
                  | :ao_tin
                  | :ar_cuit
                  | :au_abn
                  | :au_arn
                  | :aw_tin
                  | :az_tin
                  | :ba_tin
                  | :bb_tin
                  | :bd_bin
                  | :bf_ifu
                  | :bg_uic
                  | :bh_vat
                  | :bj_ifu
                  | :bo_tin
                  | :br_cnpj
                  | :br_cpf
                  | :bs_tin
                  | :by_tin
                  | :ca_bn
                  | :ca_gst_hst
                  | :ca_pst_bc
                  | :ca_pst_mb
                  | :ca_pst_sk
                  | :ca_qst
                  | :cd_nif
                  | :ch_uid
                  | :ch_vat
                  | :cl_tin
                  | :cm_niu
                  | :cn_tin
                  | :co_nit
                  | :cr_tin
                  | :cv_nif
                  | :de_stn
                  | :do_rcn
                  | :ec_ruc
                  | :eg_tin
                  | :es_cif
                  | :et_tin
                  | :eu_oss_vat
                  | :eu_vat
                  | :gb_vat
                  | :ge_vat
                  | :gn_nif
                  | :hk_br
                  | :hr_oib
                  | :hu_tin
                  | :id_npwp
                  | :il_vat
                  | :in_gst
                  | :is_vat
                  | :jp_cn
                  | :jp_rn
                  | :jp_trn
                  | :ke_pin
                  | :kg_tin
                  | :kh_tin
                  | :kr_brn
                  | :kz_bin
                  | :la_tin
                  | :li_uid
                  | :li_vat
                  | :ma_vat
                  | :md_vat
                  | :me_pib
                  | :mk_vat
                  | :mr_nif
                  | :mx_rfc
                  | :my_frp
                  | :my_itn
                  | :my_sst
                  | :ng_tin
                  | :no_vat
                  | :no_voec
                  | :np_pan
                  | :nz_gst
                  | :om_vat
                  | :pe_ruc
                  | :ph_tin
                  | :ro_tin
                  | :rs_pib
                  | :ru_inn
                  | :ru_kpp
                  | :sa_vat
                  | :sg_gst
                  | :sg_uen
                  | :si_tin
                  | :sn_ninea
                  | :sr_fin
                  | :sv_nit
                  | :th_vat
                  | :tj_tin
                  | :tr_tin
                  | :tw_vat
                  | :tz_vat
                  | :ua_vat
                  | :ug_tin
                  | :us_ein
                  | :uy_ruc
                  | :uz_tin
                  | :uz_vat
                  | :ve_rif
                  | :vn_tin
                  | :za_vat
                  | :zm_tin
                  | :zw_tin,
                optional(:value) => binary
              },
              opts :: Keyword.t()
            ) :: {:ok, Stripe.TaxId.t()} | {:error, Stripe.ApiErrors.t()} | {:error, term()}
      def create(customer, params \\ %{}, opts \\ []) do
        path =
          Stripe.OpenApi.Path.replace_path_params(
            "/v1/customers/{customer}/tax_ids",
            [
              %{
                __struct__: OpenApiGen.Blueprint.Parameter,
                in: "path",
                name: "customer",
                required: true,
                schema: %{
                  __struct__: OpenApiGen.Blueprint.Parameter.Schema,
                  any_of: [],
                  items: [],
                  name: "customer",
                  properties: [],
                  title: nil,
                  type: "string"
                }
              }
            ],
            [customer]
          )

        Stripe.Request.new_request(opts)
        |> Stripe.Request.put_endpoint(path)
        |> Stripe.Request.put_params(params)
        |> Stripe.Request.put_method(:post)
        |> Stripe.Request.make_request()
      end
    )
  )

  (
    nil

    @doc "<p>Creates a new account or customer <code>tax_id</code> object.</p>\n\n#### Details\n\n * Method: `post`\n * Path: `/v1/tax_ids`\n"
    (
      @spec create_with_owner(
              params :: %{
                optional(:expand) => list(binary),
                optional(:owner) => owner,
                optional(:type) =>
                  :ad_nrt
                  | :ae_trn
                  | :al_tin
                  | :am_tin
                  | :ao_tin
                  | :ar_cuit
                  | :au_abn
                  | :au_arn
                  | :aw_tin
                  | :az_tin
                  | :ba_tin
                  | :bb_tin
                  | :bd_bin
                  | :bf_ifu
                  | :bg_uic
                  | :bh_vat
                  | :bj_ifu
                  | :bo_tin
                  | :br_cnpj
                  | :br_cpf
                  | :bs_tin
                  | :by_tin
                  | :ca_bn
                  | :ca_gst_hst
                  | :ca_pst_bc
                  | :ca_pst_mb
                  | :ca_pst_sk
                  | :ca_qst
                  | :cd_nif
                  | :ch_uid
                  | :ch_vat
                  | :cl_tin
                  | :cm_niu
                  | :cn_tin
                  | :co_nit
                  | :cr_tin
                  | :cv_nif
                  | :de_stn
                  | :do_rcn
                  | :ec_ruc
                  | :eg_tin
                  | :es_cif
                  | :et_tin
                  | :eu_oss_vat
                  | :eu_vat
                  | :gb_vat
                  | :ge_vat
                  | :gn_nif
                  | :hk_br
                  | :hr_oib
                  | :hu_tin
                  | :id_npwp
                  | :il_vat
                  | :in_gst
                  | :is_vat
                  | :jp_cn
                  | :jp_rn
                  | :jp_trn
                  | :ke_pin
                  | :kg_tin
                  | :kh_tin
                  | :kr_brn
                  | :kz_bin
                  | :la_tin
                  | :li_uid
                  | :li_vat
                  | :ma_vat
                  | :md_vat
                  | :me_pib
                  | :mk_vat
                  | :mr_nif
                  | :mx_rfc
                  | :my_frp
                  | :my_itn
                  | :my_sst
                  | :ng_tin
                  | :no_vat
                  | :no_voec
                  | :np_pan
                  | :nz_gst
                  | :om_vat
                  | :pe_ruc
                  | :ph_tin
                  | :ro_tin
                  | :rs_pib
                  | :ru_inn
                  | :ru_kpp
                  | :sa_vat
                  | :sg_gst
                  | :sg_uen
                  | :si_tin
                  | :sn_ninea
                  | :sr_fin
                  | :sv_nit
                  | :th_vat
                  | :tj_tin
                  | :tr_tin
                  | :tw_vat
                  | :tz_vat
                  | :ua_vat
                  | :ug_tin
                  | :us_ein
                  | :uy_ruc
                  | :uz_tin
                  | :uz_vat
                  | :ve_rif
                  | :vn_tin
                  | :za_vat
                  | :zm_tin
                  | :zw_tin,
                optional(:value) => binary
              },
              opts :: Keyword.t()
            ) :: {:ok, Stripe.TaxId.t()} | {:error, Stripe.ApiErrors.t()} | {:error, term()}
      def create_with_owner(params \\ %{}, opts \\ []) do
        path = Stripe.OpenApi.Path.replace_path_params("/v1/tax_ids", [], [])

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