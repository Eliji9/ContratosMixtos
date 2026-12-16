# Detalle del contrato – Reporte de estatus Contratos Mixtos

Sección **Detalle del contrato** en el Object Page del reporte (`ZUI_REP_APR_CONT_O4`) con las
posiciones de `ZTMM_DET_CONT`. Los documentos de material (MIGO y servicio) y la hoja de servicio
se leen del historial del pedido (`I_PurchaseOrderHistoryAPI01`), también para consecutivos antiguos.

## Orden de ajuste / creación

| # | Objeto | Tipo | Acción | Archivo |
|---|--------|------|--------|---------|
| 1 | `ZTMM_DET_CONT` | Tabla | Quitar `MBLNR_MIGO` y `MBLNR_SERV` (si se crearon) + SE14 | — |
| 2 | `ZCL_MIG_OC_CONTRATOS_MIXTOS` | Clase | Quitar el `UPDATE` de documentos (si se agregó) | — |
| 3 | `ZI_REP_APR_CONT_HIST_WE` | Data Definition | Nuevo | DetalleContrato/06 |
| 4b | `ZI_REP_APR_CONT_DET_BASE` | Data Definition | Nuevo (pos. pedido = PO_ITEM / 10) | DetalleContrato/08 |
| 4 | `ZI_REP_APR_CONT_HIST_SES` | Data Definition | Nuevo (hoja de servicio por posición) | DetalleContrato/07 |
| 4c | `ZI_REP_APR_CONT_POS_CTR` | Data Definition | Nuevo (respaldo por pos. contrato) | DetalleContrato/10 |
| 4d | `ZI_REP_APR_CONT_DET_POS` | Data Definition | Nuevo (resuelve pos. pedido) | DetalleContrato/11 |
| 5 | `ZI_REP_APR_CONT_DET` | Data Definition | Nuevo / reemplazar | DetalleContrato/02 |
| 5b | `ZI_REP_APR_CONT_DET_TOT` | Data Definition | Nuevo (suma del precio total) | DetalleContrato/09 |
| 6 | `ZC_REP_APR_CONT_DET` | Data Definition | Nuevo / reemplazar | DetalleContrato/03 |
| 7 | `ZC_REP_APR_CONT_DET` | Metadata Extension | Nuevo / reemplazar | DetalleContrato/04 |
| 8 | `ZC_REP_APR_CONT` | Data Definition | Reemplazar (asociación `_Detalle`) | TrazabilidadErrores/09 |
| 9 | `ZC_REP_APR_CONT` | Metadata Extension | Reemplazar (faceta "Detalle del contrato") | TrazabilidadErrores/13 |
| 10 | `ZUI_REP_APR_CONT` | Service Definition | Reemplazar (`expose ZC_REP_APR_CONT_DET`) | TrazabilidadErrores/14 |
| 11 | `ZUI_REP_APR_CONT_O4` | Service Binding | Verificar entidades; si falta, Unpublish → Publish | — |
| 12 | `ZI_CON_MIX_LOG` | Data Definition | Reemplazar (fecha como TZNTSTMPL) | TrazabilidadErrores/03 |
| 13 | `ZI_CON_MIX_LOG_SUM` | Data Definition | Reemplazar (fecha como TZNTSTMPL) | TrazabilidadErrores/04 |
