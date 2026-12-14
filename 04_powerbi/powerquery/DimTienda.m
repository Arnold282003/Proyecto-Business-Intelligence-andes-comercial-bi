let
    Source = Csv.Document(Web.Contents(pRuta, [RelativePath="DimTienda.csv"]),[Delimiter=",", Columns=8, Encoding=65001, QuoteStyle=QuoteStyle.Csv]),
    Headers = Table.PromoteHeaders(Source,[PromoteAllScalars=true]),
    Typed = Table.TransformColumnTypes(Headers,{{"TiendaID", Int64.Type}, {"Tienda", type text}, {"Region", type text}, {"Ciudad", type text}, {"Zona", type text}, {"Latitud", type number}, {"Longitud", type number}, {"Pais", type text}},"en-US"),
    TextCols = Table.ColumnsOfType(Typed,{type text}),
    Clean = Table.TransformColumns(Typed,List.Transform(TextCols,each {_, Text.Trim, type text}))
in
    Clean