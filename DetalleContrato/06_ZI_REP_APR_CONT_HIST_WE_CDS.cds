@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Contratos mixtos - Doc. material 101 por posición'
@Metadata.ignorePropagatedAnnotations: true
// Último documento de material de entrada de mercancías (101) por posición del pedido.
// Aplica para MIGO (materiales) y para la entrada 101 que genera la hoja de servicio.
define view entity ZI_REP_APR_CONT_HIST_WE
  as select from I_PurchaseOrderHistoryAPI01
{
  key PurchaseOrder,
  key PurchaseOrderItem,
      max( PurchasingHistoryDocument ) as DocMaterial
}
where
      PurchasingHistoryCategory = 'E'      // Entrada de mercancías
  and GoodsMovementType         = '101'
group by
  PurchaseOrder,
  PurchaseOrderItem
