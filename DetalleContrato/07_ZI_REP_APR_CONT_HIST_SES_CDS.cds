@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Contratos mixtos - Hoja de servicio por posición'
@Metadata.ignorePropagatedAnnotations: true
// Última hoja de entrada de servicio por posición del pedido.
// Se lee de la hoja de servicio (lean services) con la vista liberada
// I_ServiceEntrySheetItemAPI01 (Tier 1), no del historial del pedido.
define view entity ZI_REP_APR_CONT_HIST_SES
  as select from I_ServiceEntrySheetItemAPI01
{
  key PurchaseOrder,
  key PurchaseOrderItem,
      max( ServiceEntrySheet ) as HojaServicio
}
group by
  PurchaseOrder,
  PurchaseOrderItem
