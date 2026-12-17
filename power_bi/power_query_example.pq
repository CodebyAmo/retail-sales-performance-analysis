// Illustrative Power Query transformations.
// After importing the CSV, rename the previous step to Source if needed.
let
    Source = Csv.Document(File.Contents("C:\\YOUR\\PATH\\retail_sales_raw.csv"),[Delimiter=",", Encoding=65001, QuoteStyle=QuoteStyle.Csv]),
    PromotedHeaders = Table.PromoteHeaders(Source, [PromoteAllScalars=true]),
    TrimmedText = Table.TransformColumns(PromotedHeaders,{
        {"Product", each Text.Trim(Text.From(_)), type text},
        {"Category", each Text.Proper(Text.Trim(Text.From(_))), type text},
        {"Region", each if _ = null then "Unknown" else Text.Proper(Text.Trim(Text.From(_))), type text},
        {"SalesChannel", each Text.Proper(Text.Trim(Text.From(_))), type text}
    }),
    TypedColumns = Table.TransformColumnTypes(TrimmedText,{
        {"OrderID", type text}, {"OrderDate", type date}, {"Quantity", Int64.Type},
        {"UnitPrice", Currency.Type}, {"UnitCost", Currency.Type}
    }, "en-ZA"),
    RemovedDuplicateOrders = Table.Distinct(TypedColumns, {"OrderID"}),
    ReplacedMissingQuantity = Table.ReplaceValue(RemovedDuplicateOrders,null,1,Replacer.ReplaceValue,{"Quantity"}),
    AddedRevenue = Table.AddColumn(ReplacedMissingQuantity,"Revenue", each [Quantity]*[UnitPrice], Currency.Type),
    AddedCost = Table.AddColumn(AddedRevenue,"Cost", each [Quantity]*[UnitCost], Currency.Type),
    AddedProfit = Table.AddColumn(AddedCost,"Profit", each [Revenue]-[Cost], Currency.Type)
in
    AddedProfit
