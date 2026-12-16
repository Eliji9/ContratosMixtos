# Aprobación de contratos mixtos – Precios y layout de posiciones

Mismos ajustes que en el reporte de estatus, pero sin pedido (la app se usa antes de crear la OC):
el precio sale de la **posición del contrato** (`I_PurchaseContractItem`).

| # | Objeto | Tipo | Acción | Archivo |
|---|--------|------|--------|---------|
| 1 | `ZI_APROB_CON_MIX_DET_PRC` | Data Definition | Nuevo | 01 |
| 2 | `ZI_APROB_CON_MIX_TOT` | Data Definition | Nuevo | 02 |
| 3 | `ZC_APROB_CON_MIX_DETAIL` | Data Definition | Reemplazar | 03 |
| 4 | `ZC_APROB_CON_MIX` | Data Definition | Reemplazar | 04 |
| 5 | `ZC_APROB_CON_MIX_DETAIL` | Metadata Extension | Reemplazar | 05 |
| 6 | `ZC_APROB_CON_MIX` | Metadata Extension | Agregar bloque | 06 |

Pasos 3 y 4 se activan juntos (composición padre/hijo).
