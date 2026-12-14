# Detalle del contrato – Reporte de estatus Contratos Mixtos

Agrega al Object Page del reporte (`ZUI_REP_APR_CONT_O4`) la sección **Detalle del contrato**
con las posiciones de `ZTMM_DET_CONT`, incluidos los nuevos documentos de material
(MIGO 101 y hoja de servicio).

## Orden

| # | Objeto | Acción | Archivo |
|---|--------|--------|---------|
| 1 | `ZTMM_DET_CONT` | Opcional: ya no se usan para el reporte (los documentos salen del historial) | DetalleContrato/01 |
| 2a | `ZI_REP_APR_CONT_HIST_WE` | Nuevo (Data Definition) – doc. material 101 por posición | DetalleContrato/06 |
| 2b | `ZI_REP_APR_CONT_HIST_SES` | Nuevo (Data Definition) – hoja de servicio por posición | DetalleContrato/07 |
| 2 | `ZI_REP_APR_CONT_DET` | Nuevo (Data Definition) – lee cabecera + historial del pedido | DetalleContrato/02 |
| 3 | `ZC_REP_APR_CONT_DET` | Nuevo (Data Definition) | DetalleContrato/03 |
| 4 | `ZC_REP_APR_CONT_DET` | Nuevo (Metadata Extension) | DetalleContrato/04 |
| 5 | `ZC_REP_APR_CONT` | Modificar: asociación `_Detalle` | TrazabilidadErrores/09 |
| 6 | `ZC_REP_APR_CONT` (MDE) | Modificar: faceta "Detalle del contrato" | TrazabilidadErrores/13 |
| 7 | `ZUI_REP_APR_CONT` | Modificar: `expose ZC_REP_APR_CONT_DET` | TrazabilidadErrores/14 |
| 8 | `ZUI_REP_APR_CONT_O4` | Verificar entidad; si no aparece, Unpublish → Publish | — |
| 9 | `ZCL_MIG_OC_CONTRATOS_MIXTOS` | Opcional: UPDATE de documentos (no necesario para el reporte) | DetalleContrato/05 |

Corrección incluida: `ZI_CON_MIX_LOG` y `ZI_CON_MIX_LOG_SUM` (TrazabilidadErrores/03 y 04) exponen la fecha como `TZNTSTMPL` para que Fiori la muestre como fecha/hora.
