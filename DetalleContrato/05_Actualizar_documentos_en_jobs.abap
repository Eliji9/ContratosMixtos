*======================================================================
* YA NO ES NECESARIO para el reporte.
* Desde la versión con ZI_REP_APR_CONT_HIST_WE / _SES, el reporte lee los
* documentos directamente del historial del pedido (I_PurchaseOrderHistoryAPI01).
* Este UPDATE solo sirve si además quieren guardar el dato en ZTMM_DET_CONT.
*======================================================================
*======================================================================
* Guardar el documento de material en ZTMM_DET_CONT cuando el job
* (ZCL_MIG_OC_CONTRATOS_MIXTOS) crea la MIGO 101 o la hoja de servicio
* SIN error. Va en la rama de éxito, después del COMMIT del documento.
*
* OJO: en ZTMM_DET_CONT el campo EBELN guarda el CONTRATO, no el pedido.
* El pedido solo está en la cabecera ZTMM_H_COT. Por eso:
*   1) pedido (lv_ebeln)  -> ZTMM_H_COT  -> consecutivo + país
*   2) consecutivo + país + posición del pedido (PO_ITEM) -> ZTMM_DET_CONT
*======================================================================

" 1) Consecutivo que generó el pedido (los consecutivos anulados no tienen pedido)
SELECT SINGLE FROM ztmm_h_cot
  FIELDS zcont_consec, land1
  WHERE ebeln = @lv_ebeln
  INTO @DATA(ls_cab).

IF sy-subrc = 0.

*----------------------------------------------------------------------
* A) MIGO 101 (contrato de materiales) – éxito
*    lv_mblnr = documento de material devuelto por la API
*----------------------------------------------------------------------
  IF et_return IS INITIAL AND lv_mblnr IS NOT INITIAL.
    UPDATE ztmm_det_cont
       SET mblnr_migo  = @lv_mblnr
     WHERE consecutivo = @ls_cab-zcont_consec
       AND pais        = @ls_cab-land1
       AND po_item     = @lv_ebelp.        " posición del pedido (10, 20, ...)
  ENDIF.

*----------------------------------------------------------------------
* B) Hoja de entrada de servicio (contrato de servicios) – éxito
*    lv_mblnr_serv = documento de material generado al aceptar la hoja
*----------------------------------------------------------------------
  IF et_return IS INITIAL AND lv_mblnr_serv IS NOT INITIAL.
    UPDATE ztmm_det_cont
       SET mblnr_serv  = @lv_mblnr_serv
     WHERE consecutivo = @ls_cab-zcont_consec
       AND pais        = @ls_cab-land1
       AND po_item     = @lv_ebelp.
  ENDIF.

ENDIF.

* Notas:
* - Si el job procesa el pedido completo (no por posición), quita la condición
*   de PO_ITEM y se actualizan todas las posiciones del consecutivo.
* - Si la posición tiene varias imputaciones (POSICION 1, 2, 3...), todas
*   reciben el mismo documento de material (es un documento por posición).
* - El UPDATE queda en el LUW del job; lo confirma el COMMIT WORK existente.
