let
    Source = Csv.Document(Web.Contents(pRuta, [RelativePath="FactVentas.csv"]),[Delimiter=",", Columns=18, Encoding=65001, QuoteStyle=QuoteStyle.Csv]),
    Headers = Table.PromoteHeaders(Source,[PromoteAllScalars=true]),
    Typed = Table.TransformColumnTypes(Headers,{{"DetalleID", Int64.Type}, {"PedidoID", Int64.Type}, {"ProductoID", Int64.Type}, {"Cantidad", Int64.Type}, {"PrecioUnitarioCent", Int64.Type}, {"CostoUnitarioCent", Int64.Type}, {"DescuentoBps", Int64.Type}, {"VentaBrutaCent", Int64.Type}, {"DescuentoCent", Int64.Type}, {"VentaNetaCent", Int64.Type}, {"CostoTotalCent", Int64.Type}, {"IGVCent", Int64.Type}, {"Fecha", type date}, {"ClienteID", Int64.Type}, {"TiendaID", Int64.Type}, {"VendedorID", Int64.Type}, {"Canal", type text}, {"UtilidadCent", Int64.Type}},"en-US"),
    TextCols = Table.ColumnsOfType(Typed,{type text}),
    Clean = Table.TransformColumns(Typed,List.Transform(TextCols,each {_, Text.Trim, type text}))
in
    Clean