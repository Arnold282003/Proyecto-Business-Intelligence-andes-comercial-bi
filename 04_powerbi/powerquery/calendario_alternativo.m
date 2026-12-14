let
    Fechas = List.Dates(#date(2023,1,1),1096,#duration(1,0,0,0)),
    Tabla = Table.FromList(Fechas,Splitter.SplitByNothing(),{"Fecha"}),
    Tipo = Table.TransformColumnTypes(Tabla,{{"Fecha", type date}}),
    Anio = Table.AddColumn(Tipo,"Anio",each Date.Year([Fecha]),Int64.Type),
    MesNumero = Table.AddColumn(Anio,"MesNumero",each Date.Month([Fecha]),Int64.Type),
    Mes = Table.AddColumn(MesNumero,"Mes",each {"Ene","Feb","Mar","Abr","May","Jun","Jul","Ago","Sep","Oct","Nov","Dic"}{[MesNumero]-1},type text),
    AnioMes = Table.AddColumn(Mes,"AnioMes",each Date.ToText([Fecha],"yyyy-MM"),type text),
    Orden = Table.AddColumn(AnioMes,"AnioMesOrden",each [Anio]*100+[MesNumero],Int64.Type),
    Tri = Table.AddColumn(Orden,"Trimestre",each Date.QuarterOfYear([Fecha]),Int64.Type),
    Dia = Table.AddColumn(Tri,"DiaSemana",each Date.DayOfWeek([Fecha],Day.Monday)+1,Int64.Type)
in Dia