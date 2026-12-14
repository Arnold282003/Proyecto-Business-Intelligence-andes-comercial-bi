# Andes Comercial - Business Intelligence

Análisis de ventas, rentabilidad y clientes de Andes Comercial, una empresa ficticia que vende tecnología, electrohogar, hogar, oficina y deportes en ocho tiendas del Perú. Los datos son sintéticos, van de 2023 a 2025 y están en soles (sin IGV).

## Dashboard

[Descargar Andes_Comercial.pbix](https://github.com/Arnold282003/Proyecto-Business-Intelligence-andes-comercial-bi/raw/main/04_powerbi/Andes_Comercial.pbix)

Se abre directamente con Power BI Desktop y ya trae los datos cargados.

También está la [versión de proyecto de Power BI (ZIP)](https://github.com/Arnold282003/Proyecto-Business-Intelligence-andes-comercial-bi/raw/main/04_powerbi/Andes_Comercial_PowerBI.zip), que carga los datos desde este repositorio, y una [versión web del dashboard](https://github.com/Arnold282003/Proyecto-Business-Intelligence-andes-comercial-bi/raw/main/04_powerbi/informe_interactivo.html) que se abre en cualquier navegador. Más detalles en [instalacion_powerbi.md](05_documentacion/instalacion_powerbi.md).

![Resumen ejecutivo](05_documentacion/img/dashboard_1_resumen.jpg)

<details>
<summary>Ver las demás páginas</summary>

### Productos y rentabilidad

![Productos y rentabilidad](05_documentacion/img/dashboard_2_productos.jpg)

### Clientes

![Clientes](05_documentacion/img/dashboard_3_clientes.jpg)

### Geografía y tiempo

![Geografía y tiempo](05_documentacion/img/dashboard_4_geografia.jpg)

</details>

## Pregunta de negocio

¿Cómo evolucionan las ventas y el margen, y qué categorías, regiones y clientes explican esos resultados?

## Resultados principales

| Año | Ventas netas | Margen bruto | Pedidos | Ticket promedio |
|---|---:|---:|---:|---:|
| 2023 | S/ 11,031,757 | 20.5 % | 3,561 | S/ 3,097.94 |
| 2024 | S/ 13,346,027 | 19.2 % | 3,944 | S/ 3,383.88 |
| 2025 | S/ 15,186,809 | 18.8 % | 4,495 | S/ 3,378.60 |

- Las ventas crecieron 21.0 % en 2024 y 13.8 % en 2025, hasta S/ 39.6 millones en los tres años.
- El margen bajó de 20.5 % a 18.8 % porque los costos subieron más rápido que los precios. Aun así, la utilidad bruta siguió creciendo.
- Tecnología es el 81 % de las ventas, pero tiene el margen más bajo (15.6 %). Hogar (49.0 %), Oficina (37.2 %) y Deportes (34.9 %) dejan mucho más por cada sol vendido.
- Lima concentra el 26.7 % de las ventas. Le siguen Lambayeque y La Libertad, con cerca del 13 % cada una.
- La tienda física genera el 70.4 % de las ventas y la web el 29.6 %, con márgenes casi iguales.
- El descuento promedio fue de 5.4 % sobre la venta bruta.
- En la segmentación RFM, los "Campeones" son el 13.8 % de los compradores y aportan el 39.2 % de las ventas. Hay 301 clientes "En riesgo" que convendría reactivar.

## Recomendaciones

- Revisar precios, costos y descuentos en Tecnología, que es donde más se pierde margen.
- Impulsar las categorías con mejor margen (Hogar, Oficina y Deportes).
- Cuidar a los clientes "Campeones" y lanzar una campaña para recuperar a los que están "En riesgo".
- Planificar inventario y personal para diciembre, que es el mes más fuerte de cada año.

## Herramientas

Power BI (Power Query, DAX y modelo estrella), Python, SQL, SQLite y PostgreSQL.

## Flujo del proyecto

Datos de origen → limpieza y validación con Python → base SQLite y modelo estrella → consultas SQL de control → dashboard en Power BI

![Modelo en estrella](05_documentacion/modelo_estrella.svg)

## Cómo ejecutarlo

Solo se necesita Python 3.10 o superior, sin librerías extra. Para regenerar los datos, la base SQLite, el proyecto de Power BI, las pruebas y la documentación:

```powershell
python 03_python_etl/run_all.py
```

Para usar PostgreSQL, revisa la última sección de [instalacion_powerbi.md](05_documentacion/instalacion_powerbi.md).

## Estructura

```text
01_datos/          datos de origen, modelo estrella en CSV y base SQLite
02_sql/            esquemas, carga y consultas de control (SQLite y PostgreSQL)
03_python_etl/     generación de datos, ETL y construcción del dashboard
04_powerbi/        proyecto de Power BI, medidas DAX, Power Query y versión web
05_documentacion/  arquitectura, diccionario de datos, hallazgos y capturas
06_pruebas/        pruebas automáticas y cifras de control
```

## Licencia

[MIT](LICENSE)
