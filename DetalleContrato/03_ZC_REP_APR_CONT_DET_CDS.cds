@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Detalle del contrato mixto'
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
define view entity ZC_REP_APR_CONT_DET
  as select from ZI_REP_APR_CONT_DET
{
  key Consecutivo,
  key Pais,
  key Ebelp,
  key Posicion,
  key PoItem,
  key SubItem,
  key SerialNum,

      @EndUserText.label: 'Tipo imputación'
      TipoImputacion,
      @EndUserText.label: 'Distribución'
      Distribucion,
      UnitField,
      @EndUserText.label: 'Cantidad'
      @Semantics.quantity.unitOfMeasure: 'UnitField'
      Cantidad,
      Moneda,
      @EndUserText.label: 'Precio'
      @Semantics.amount.currencyCode: 'Moneda'
      Precio,
      @EndUserText.label: 'Precio total'
      @Semantics.amount.currencyCode: 'Moneda'
      PrecioTotal,
      @EndUserText.label: 'Ind. impuestos'
      Iva,
      @EndUserText.label: 'Centro de costos'
      CentroCostos,
      @EndUserText.label: 'Elemento PEP'
      IndicadorPep,
      @EndUserText.label: 'Solicitud de pedido'
      NumSolped,
      @EndUserText.label: 'Pos. solicitud'
      NumPosSolped,
      @EndUserText.label: 'Contrato'
      Contrato,
      @EndUserText.label: 'Pedido de compra'
      PedidoCompra,
      @EndUserText.label: 'Posición pedido'
      PosicionPedido,
      @EndUserText.label: 'Material'
      Material,
      @EndUserText.label: 'Nombre del material'
      NombreMaterial,

      @EndUserText.label: 'Doc. material MIGO'
      DocMaterial,
      @EndUserText.label: 'Hoja de servicio'
      HojaServicio,

      CreatedBy,
      CreatedAt,
      LastChangedBy,
      LastChangedAt
}
