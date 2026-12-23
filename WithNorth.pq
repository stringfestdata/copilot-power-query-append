let
    Regions = {"East", "West", "South", "North"},
    Workbook = Excel.CurrentWorkbook(),
    Tables = List.Transform(Regions, each Workbook{[Name = _]}[Content]),
    Appended = Table.Combine(Tables),
    Ordered = Table.ReorderColumns(Appended, {"Region", "Week", "Sales", "AdSpend"}),
    Typed = Table.TransformColumnTypes(Ordered, {
        {"Region", type text}, {"Week", Int64.Type},
        {"Sales", Currency.Type}, {"AdSpend", Currency.Type}
    })
in
    Typed

