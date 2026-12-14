let
    Source = Csv.Document(Web.Contents(pRuta, [RelativePath="DimVendedor.csv"]),[Delimiter=",", Columns=3, Encoding=65001, QuoteStyle=QuoteStyle.Csv]),
    Headers = Table.PromoteHeaders(Source,[PromoteAllScalars=true]),
    Typed = Table.TransformColumnTypes(Headers,{{"VendedorID", Int64.Type}, {"TiendaID", Int64.Type}, {"Vendedor", type text}},"en-US"),
    TextCols = Table.ColumnsOfType(Typed,{type text}),
    Clean = Table.TransformColumns(Typed,List.Transform(TextCols,each {_, Text.Trim, type text}))
in
    Clean