defmodule Stripe.OpenApi.Phases.BuildModules do
  @moduledoc false
  def run(blueprint, _options \\ []) do
    components =
      for {name, map} <- blueprint.source["components"]["schemas"],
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
             # Operations on different paths can share a method name. They all have to reach the
             # operation mapping in `Stripe.OpenApi.Phases.Compile`, which names them apart.
             |> Enum.uniq_by(&{&1["method_name"], &1["operation"], &1["path"]})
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
