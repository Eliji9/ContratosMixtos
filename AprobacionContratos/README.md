# Aprobación de contratos mixtos – Precios y layout de posiciones

El precio sale de la tabla de detalle si es distinto de 0; si no, de la posición del contrato
(`I_PurchaseContractItem`). Las proyecciones no permiten leer campos de asociaciones nuevas,
por eso los campos se agregan en las vistas de interfaz `ZI_APROB_*`.

| # | Objeto | Tipo | Acción | Archivo |
|---|--------|------|--------|---------|
| 1 | `ZI_APROB_CON_MIX_DET_PRC` | Data Definition | Nuevo | 01 |
| 2 | `ZI_APROB_CON_MIX_TOT` | Data Definition | Nuevo | 02 |
| 3 | `ZI_APROB_CON_MIX_DETAIL` | Data Definition | Reemplazar | 03a |
| 4 | `ZI_APROB_CON_MIX` | Data Definition | Agregar 2 bloques | 04a |
| 5 | `ZC_APROB_CON_MIX_DETAIL` | Data Definition | Reemplazar | 03 |
| 6 | `ZC_APROB_CON_MIX` | Data Definition | Reemplazar | 04 |
| 7 | `ZC_APROB_CON_MIX_DETAIL` | Metadata Extension | Reemplazar | 05 |
| 8 | MDE de `ZI_APROB_CON_MIX` (cabecera) | Metadata Extension | Reemplazar | 06 |

Pasos 3-6 se activan juntos (Activate All): son padre e hijo de la composición.
