@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Detalle contratos mixtos - Base normalizada'
@Metadata.ignorePropagatedAnnotations: true
// Normaliza la posición del pedido al formato de SAP (NUMC 5 con ceros: 00010)
// para poder cruzar con las vistas del pedido (PurchaseOrderItem).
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

      cast( lpad( rtrim( ltrim( cast( ebelp as abap.char(10) ), ' ' ), ' ' ), 5, '0' )
            as ebelp ) as EbelpPedido,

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
