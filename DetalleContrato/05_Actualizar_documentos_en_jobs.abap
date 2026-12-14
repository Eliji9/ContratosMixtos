*======================================================================
* Guardar el documento de material en ZTMM_DET_CONT cuando el job
* (ZCL_MIG_OC_CONTRATOS_MIXTOS) crea la MIGO 101 o la hoja de servicio
* SIN error. Va en la rama de éxito, después del COMMIT del documento.
*======================================================================

*----------------------------------------------------------------------
* A) MIGO 101 (contrato de materiales) – éxito
*    lv_mblnr = documento de material devuelto por la API
*----------------------------------------------------------------------
IF et_return IS INITIAL AND lv_mblnr IS NOT INITIAL.
  UPDATE ztmm_det_cont
     SET mblnr_migo = @lv_mblnr
   WHERE ebeln   = @lv_ebeln
     AND po_item = @lv_ebelp.          " ajusta al campo de posición que uses
ENDIF.

*----------------------------------------------------------------------
* B) Hoja de entrada de servicio (contrato de servicios) – éxito
*    lv_mblnr_serv = documento de material generado al aceptar la hoja
*----------------------------------------------------------------------
IF et_return IS INITIAL AND lv_mblnr_serv IS NOT INITIAL.
  UPDATE ztmm_det_cont
     SET mblnr_serv = @lv_mblnr_serv
   WHERE ebeln   = @lv_ebeln
     AND po_item = @lv_ebelp.
ENDIF.

* Nota: el UPDATE queda en el mismo LUW del job; el COMMIT WORK que ya hace
* el job después del documento lo confirma. Si la posición tiene varias
* imputaciones (SERIAL_NUM), todas reciben el mismo documento de material.
