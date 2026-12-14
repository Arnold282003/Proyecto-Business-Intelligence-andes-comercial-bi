let
    Source = Csv.Document(Web.Contents(pRuta, [RelativePath="DimProducto.csv"]),[Delimiter=",", Columns=6, Encoding=65001, QuoteStyle=QuoteStyle.Csv]),
    Headers = Table.PromoteHeaders(Source,[PromoteAllScalars=true]),
    Typed = Table.TransformColumnTypes(Headers,{{"ProductoID", Int64.Type}, {"Producto", type text}, {"CategoriaID", Int64.Type}, {"PrecioBaseCent", Int64.Type}, {"CostoBaseCent", Int64.Type}, {"Categoria", type text}},"en-US"),
    TextCols = Table.ColumnsOfType(Typed,{type text}),
    Clean = Table.TransformColumns(Typed,List.Transform(TextCols,each {_, Text.Trim, type text}))
in
    Clean