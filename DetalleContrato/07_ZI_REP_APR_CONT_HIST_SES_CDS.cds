@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Contratos mixtos - Hoja de servicio por posición'
@Metadata.ignorePropagatedAnnotations: true
// Última hoja de entrada de servicio por posición del pedido.
// Si existe, la posición es de servicios y su doc. material 101 se muestra como "servicio".
define view entity ZI_REP_APR_CONT_HIST_SES
  as select from I_PurchaseOrderHistoryAPI01
{
  key PurchaseOrder,
  key PurchaseOrderItem,
      max( PurchasingHistoryDocument ) as HojaServicio
}
where
  PurchasingHistoryCategory = 'D'          // Hoja de entrada de servicio
group by
  PurchaseOrder,
  PurchaseOrderItem
