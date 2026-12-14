let
    Source = Csv.Document(Web.Contents(pRuta, [RelativePath="DimFecha.csv"]),[Delimiter=",", Columns=8, Encoding=65001, QuoteStyle=QuoteStyle.Csv]),
    Headers = Table.PromoteHeaders(Source,[PromoteAllScalars=true]),
    Typed = Table.TransformColumnTypes(Headers,{{"Fecha", type date}, {"Anio", Int64.Type}, {"MesNumero", Int64.Type}, {"Mes", type text}, {"AnioMes", type text}, {"AnioMesOrden", Int64.Type}, {"Trimestre", Int64.Type}, {"DiaSemana", Int64.Type}},"en-US"),
    TextCols = Table.ColumnsOfType(Typed,{type text}),
    Clean = Table.TransformColumns(Typed,List.Transform(TextCols,each {_, Text.Trim, type text}))
in
    Clean