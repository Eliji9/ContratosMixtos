@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Detalle contratos mixtos - Pos. pedido resuelta'
@Metadata.ignorePropagatedAnnotations: true
/*+[hideWarning] { "IDS" : [ "CARDINALITY_CHECK" ] } */
// Resuelve la posición real del pedido para cada fila del detalle:
//  1) PO_ITEM / 10 (consecutivos nuevos), si esa posición existe en el pedido.
//  2) Si no, la posición del pedido que referencia la misma posición del
//     contrato (EBELP), solo cuando es única (consecutivos antiguos).
define view entity ZI_REP_APR_CONT_DET_POS
  as select from ZI_REP_APR_CONT_DET_BASE as Det

    // Cabecera: aquí está el pedido de compra real (en el detalle EBELN es el contrato)
    left outer to one join ztmm_h_cot               as Cab on  Cab.zcont_consec = Det.consecutivo

    // 1) Regla PO_ITEM / 10: ¿existe esa posición en el pedido?
    left outer to one join I_PurchaseOrderItemAPI01 as Chk on  Chk.PurchaseOrder     = Cab.ebeln
                                                          and Chk.PurchaseOrderItem = Det.PosPedido

    // 2) Respaldo: posición del pedido que referencia la posición del contrato
    left outer to one join ZI_REP_APR_CONT_POS_CTR  as Ctr on  Ctr.PurchaseOrder        = Cab.ebeln
                                                          and Ctr.PurchaseContract     = Det.ebeln
                                                          and Ctr.PurchaseContractItem = Det.ebelp
                                                          and Ctr.NumPos               = 1
{
  key Det.consecutivo,
  key Det.pais,
  key Det.ebelp,
  key Det.posicion,
  key Det.po_item,
  key Det.sub_item,
  key Det.serial_num,

      Cab.ebeln as PedidoCompra,
      cast( coalesce( Chk.PurchaseOrderItem, Ctr.PosPedido ) as ebelp ) as PosPedido,

      Det.tipo_imputacion,
      Det.distribucion,
      Det.unit_field,
      @Semantics.quantity.unitOfMeasure: 'unit_field'
      Det.cantidad,
      Det.moneda,
      @Semantics.amount.currencyCode: 'moneda'
      Det.precio,
      Det.iva,
      Det.centro_costos,
      Det.indicador_pep,
      Det.num_solped,
      Det.num_pos_solped,
      Det.ebeln,
      Det.createdby,
      Det.createdat,
      Det.lastchangedby,
      Det.lastchangedat
}
