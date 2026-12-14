let
    Source = Csv.Document(Web.Contents(pRuta, [RelativePath="DimCliente.csv"]),[Delimiter=",", Columns=12, Encoding=65001, QuoteStyle=QuoteStyle.Csv]),
    Headers = Table.PromoteHeaders(Source,[PromoteAllScalars=true]),
    Typed = Table.TransformColumnTypes(Headers,{{"ClienteID", Int64.Type}, {"Cliente", type text}, {"Region", type text}, {"FechaAlta", type date}, {"TipoCliente", type text}, {"RecenciaDias", Int64.Type}, {"FrecuenciaRFM", Int64.Type}, {"MonetarioCent", Int64.Type}, {"RScore", Int64.Type}, {"FScore", Int64.Type}, {"MScore", Int64.Type}, {"SegmentoRFM", type text}},"en-US"),
    TextCols = Table.ColumnsOfType(Typed,{type text}),
    Clean = Table.TransformColumns(Typed,List.Transform(TextCols,each {_, Text.Trim, type text}))
in
    Clean