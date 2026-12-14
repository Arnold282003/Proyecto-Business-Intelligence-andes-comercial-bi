# Pruebas

| Componente | Qué se revisa | Resultado |
| --- | --- | --- |
| Generador | Python, semilla 20261101 | 30 000 líneas, 12 000 pedidos |
| ETL | Relectura y transformación con `--from-csv` | Correcto |
| SQLite | Carga con llaves foráneas y restricciones activas | Sin errores |
| Datos y cálculos | 23 pruebas con unittest | 23 aprobadas |
| Reproducibilidad | Segunda generación y comparación SHA-256 de 14 CSV | Idénticos |
| Power BI (PBIR) | 43 archivos JSON contra los esquemas oficiales | Sin errores |
| Power BI (modelo) | Campos usados por los visuales contra columnas y medidas del modelo | Sin referencias rotas |
| HTML | 8 casos de lógica de filtros | Aprobados |
| Filtro cruzado | Año 2025 + Lima + Tecnología contra SQLite | S/ 3 161 435,83, coincide |

## Qué cubren

Llaves primarias únicas, campos obligatorios, llaves foráneas, calendario sin huecos, cantidades y descuentos válidos, costo positivo y vendedor asignado a la tienda correcta. Se recalcula cada línea (bruto, descuento, neto, costo, utilidad e IGV) y se cuadran los totales anuales y mensuales entre Python y SQLite. La segmentación RFM se verifica de forma independiente.

También hay casos negativos (clave repetida, campo vacío, cantidad negativa o fraccionaria, importe corrupto) que deben lanzar error.

## Cifras de control

| Métrica | Valor |
| --- | --- |
| Ventas netas | S/ 39 564 593,23 |
| Costo | S/ 31 887 479,70 |
| Utilidad bruta | S/ 7 677 113,53 |
| Margen | 19,40 % |
| Pedidos | 12 000 |
| Clientes compradores | 1 959 |
| Unidades | 64 646 |

El detalle está en `kpis_esperados.json`, `mensuales_esperados.csv`, `productos_esperados.csv` y `rfm_esperado.csv`. Para comparar con Power BI, ejecuta `consultas_aceptacion.dax` en la Vista de consultas DAX.

## Cómo ejecutarlas

```bash
python 03_python_etl/run_all.py
python -m pip install -r 06_pruebas/requirements_validacion.txt
python 06_pruebas/validate_pbir.py
node 06_pruebas/test_html_logic.mjs
```

Node solo hace falta para la prueba del HTML.
