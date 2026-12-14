@EndUserText.label: 'Reporte de aprobaciones de contratos'
define service ZUI_REP_APR_CONT {
  expose ZC_REP_APR_CONT;
  expose ZC_CON_MIX_LOG;        // log de errores (navegación _Errores)
  expose ZC_REP_APR_CONT_DET;   // NUEVO: detalle del contrato (navegación _Detalle)
}
