@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Detalle de contratos mixtos - Básica'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZI_REP_APR_CONT_DET
  as select from ztmm_det_cont
{
      // Llave técnica: incluye todos los campos de posición/imputación
      // para que cada fila sea única aunque la llave de la tabla sea menor
  key consecutivo       as Consecutivo,
  key pais              as Pais,
  key ebelp             as Ebelp,
  key posicion          as Posicion,
  key po_item           as PoItem,
  key sub_item          as SubItem,
  key serial_num        as SerialNum,

      tipo_imputacion   as TipoImputacion,
      distribucion      as Distribucion,
      unit_field        as UnitField,
      @Semantics.quantity.unitOfMeasure: 'UnitField'
      cantidad          as Cantidad,
      moneda            as Moneda,
      @Semantics.amount.currencyCode: 'Moneda'
      precio            as Precio,
      iva               as Iva,
      centro_costos     as CentroCostos,
      indicador_pep     as IndicadorPep,
      num_solped        as NumSolped,
      num_pos_solped    as NumPosSolped,
      ebeln             as Ebeln,

      // NUEVOS
      mblnr_migo        as MblnrMigo,
      mblnr_serv        as MblnrServicio,

      createdby         as CreatedBy,
      createdat         as CreatedAt,
      lastchangedby     as LastChangedBy,
      lastchangedat     as LastChangedAt
}
