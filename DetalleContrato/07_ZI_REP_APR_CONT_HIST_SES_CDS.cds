@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Contratos mixtos - Hoja de servicio por posición'
@Metadata.ignorePropagatedAnnotations: true
// Última hoja de entrada de servicio (SES) por posición del pedido.
// Historial de pedido: tipo de operación 9 = Hoja de entrada de servicio
// (categoría D). Se filtra por cualquiera de los dos para cubrir SES clásica y lean.
define view entity ZI_REP_APR_CONT_HIST_SES
  as select from I_PurchaseOrderHistoryAPI01
{
  key PurchaseOrder,
  key PurchaseOrderItem,
      max( PurchasingHistoryDocument ) as HojaServicio
}
where
     PurchasingHistoryDocumentType = '9'
  or PurchasingHistoryCategory     = 'D'
group by
  PurchaseOrder,
  PurchaseOrderItem
