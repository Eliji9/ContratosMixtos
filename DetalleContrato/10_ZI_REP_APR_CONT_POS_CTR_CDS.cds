@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Contratos mixtos - Pos. pedido por pos. contrato'
@Metadata.ignorePropagatedAnnotations: true
// Para cada pedido y posición de contrato referenciada: cuántas posiciones del
// pedido la usan y cuál es la primera. Respaldo para consecutivos antiguos
// que no guardaban la posición del pedido (PO_ITEM).
define view entity ZI_REP_APR_CONT_POS_CTR
  as select from I_PurchaseOrderItemAPI01
{
  key PurchaseOrder,
  key PurchaseContract,
  key PurchaseContractItem,
      min( PurchaseOrderItem ) as PosPedido,
      count( * )               as NumPos
}
where
  PurchaseContract is not initial
group by
  PurchaseOrder,
  PurchaseContract,
  PurchaseContractItem
