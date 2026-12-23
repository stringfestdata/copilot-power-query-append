let
    Stores = {"Portland", "Salem", "Eugene", "Bend", "Medford"},
    Workbook = Excel.CurrentWorkbook(),
    WithStore = List.Transform(Stores, (city) =>
        Table.AddColumn(Workbook{[Name = city]}[Content], "Store", each city, type text)
    ),
    Appended = Table.Combine(WithStore),
    Typed = Table.TransformColumnTypes(Appended, {
        {"Week", Int64.Type}, {"Sales", Currency.Type}, {"AdSpend", Currency.Type}
    }),
    Ordered = Table.ReorderColumns(Typed, {"Week", "Sales", "AdSpend", "Store"})
in
    Ordered
