# Abrir el dashboard en Power BI Desktop

## Requisitos

- Windows con Power BI Desktop actualizado.
- Conexión a internet la primera vez, porque los datos se cargan desde la carpeta `01_datos/star/` de este repositorio.

## Pasos

1. Descarga `Andes_Comercial_PowerBI.zip` y descomprímelo completo. No muevas solo el archivo `.pbip`: necesita las carpetas que lo acompañan.
2. Abre `Andes.pbip` con doble clic.
3. Si Power BI pide credenciales para `raw.githubusercontent.com`, elige **Anónimo** y pulsa **Conectar**.
4. Pulsa **Actualizar** en la cinta de Inicio para cargar los datos.
5. Si quieres un solo archivo, usa **Archivo > Guardar como** y elige el formato `.pbix`.

## Usar los datos en tu computadora (opcional)

Si prefieres trabajar sin internet, ve a **Transformar datos > Editar parámetros** y cambia `pRuta` por la ruta de tu carpeta `01_datos/star/`, terminada en `/`. Por ejemplo: `C:/andes-comercial-bi/01_datos/star/`. Luego reemplaza `Web.Contents(pRuta, [RelativePath="Tabla.csv"])` por `File.Contents(pRuta & "Tabla.csv")` en cada consulta.

## Construirlo desde cero

Si prefieres armar el informe a mano:

1. Crea un informe vacío. En **Transformar datos > Nueva consulta > Consulta en blanco**, pega el contenido de `04_powerbi/powerquery/pRuta.m` y nombra la consulta `pRuta`.
2. Repite con `DimFecha`, `DimCliente`, `DimProducto`, `DimTienda`, `DimVendedor` y `FactVentas`, pegando el archivo `.m` del mismo nombre.
3. Cierra y aplica. En la vista de modelo, crea las cinco relaciones de `modelo_estrella.md` (dimensiones del lado 1, `FactVentas` del lado varios, filtro en una dirección).
4. Marca `DimFecha` como tabla de fechas. Ordena `Mes` por `MesNumero` y `AnioMes` por `AnioMesOrden`.
5. Crea las medidas de `04_powerbi/medidas.dax` una por una dentro de `FactVentas`.
6. Arma las cuatro páginas (lienzo de 1440×900) siguiendo `manual_dashboard.md` e importa el tema `04_powerbi/tema_andes.json` desde **Vista > Temas > Examinar temas**.

## Comprobar las cifras

Las consultas de `06_pruebas/consultas_aceptacion.dax` se pueden ejecutar en la **Vista de consultas DAX**. Los resultados deben coincidir con `kpis_esperados.json` y los CSV de `06_pruebas/`.

## PostgreSQL (opcional)

Crea una base vacía y, desde la raíz del proyecto, ejecuta:

```bash
psql -d andes_bi -v ON_ERROR_STOP=1 -f 02_sql/01_schema_postgresql.sql
psql -d andes_bi -v ON_ERROR_STOP=1 -f 02_sql/02_carga_postgresql.sql
psql -d andes_bi -v ON_ERROR_STOP=1 -f 02_sql/03_consultas_control.sql
```

El script de esquema no borra tablas, así que conviene usar una base nueva.
