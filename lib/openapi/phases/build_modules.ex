defmodule Stripe.OpenApi.Phases.BuildModules do
  @moduledoc false

  # Schemas whose generated module would collide with a hand-written one in lib/stripe/.
  # "error" is the API error envelope (Stripe calls it StripeErrorResponse); it carries no
  # operations and would be generated as Stripe.Error, clashing with lib/stripe/error.ex.
  @excluded_schemas ~w(error)

  def run(blueprint, _options \\ []) do
    components =
      for {name, map} <- blueprint.source["components"]["schemas"],
          name not in @excluded_schemas,
          # map["x-stripeOperations"] != nil,
          map["x-resourceId"] != nil || map["x-stripeResource"] != nil || name == "api_errors",
          into: %{} do
        resource =
          (map["x-resourceId"] || name) |> String.split(".") |> Enum.map(&Macro.camelize/1)

        {name,
         %OpenApiGen.Blueprint.Schema{
           name: name,
           description: map["description"],
           operations:
             (map["x-stripeOperations"] || [])
             # see connect/account_test.exs
             |> Enum.uniq_by(& &1["method_name"])
             |> Enum.map(&%{&1 | "method_name" => Macro.underscore(&1["method_name"])}),
           # credo:disable-for-next-line Credo.Check.Warning.UnsafeToAtom
           module: Module.concat(["Stripe" | resource]),
           properties: map["properties"] || %{},
           expandable_fields:
             map
             |> Map.get("x-expandableFields", [])
             |> Enum.map(&String.to_atom/1)
         }}
      end

    {:ok, %{blueprint | components: components}}
  end
end
