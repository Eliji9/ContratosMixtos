@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Detalle contratos mixtos - Base con pos. pedido'
@Metadata.ignorePropagatedAnnotations: true
// Calcula la posición del pedido de compra a partir de PO_ITEM:
// PO_ITEM 00010 -> pos. pedido 00001, 00020 -> 00002, ... (PO_ITEM / 10)
// EBELP es la posición del CONTRATO (10, 20) y no sirve para cruzar con el pedido.
define view entity ZI_REP_APR_CONT_DET_BASE
  as select from ztmm_det_cont
{
  key consecutivo,
  key pais,
  key ebelp,
  key posicion,
  key po_item,
  key sub_item,
  key serial_num,

      cast( division( cast( po_item as abap.int4 ), 10, 0 ) as abap.numc(5) ) as PosPedido,

      tipo_imputacion,
      distribucion,
      unit_field,
      @Semantics.quantity.unitOfMeasure: 'unit_field'
      cantidad,
      moneda,
      @Semantics.amount.currencyCode: 'moneda'
      precio,
      iva,
      centro_costos,
      indicador_pep,
      num_solped,
      num_pos_solped,
      ebeln,
      createdby,
      createdat,
      lastchangedby,
      lastchangedat
}
