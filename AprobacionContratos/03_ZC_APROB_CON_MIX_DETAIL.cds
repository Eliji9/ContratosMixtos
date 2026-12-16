@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Projection de detalle de solicitud'
@Metadata.allowExtensions: true
define view entity ZC_APROB_CON_MIX_DETAIL
  as projection on ZI_APROB_CON_MIX_DETAIL
  association [1..1] to ZI_APROB_CON_MIX_DETAIL  as _base on  $projection.Consecutivo     = _base.Consecutivo
                                                         and $projection.Pais            = _base.Pais
                                                         and $projection.PosItemContrato = _base.PosItemContrato
                                                         and $projection.Posicion        = _base.Posicion
                                                         and $projection.PoItem          = _base.PoItem
                                                         and $projection.SubItem         = _base.SubItem
                                                         and $projection.SerialNum       = _base.SerialNum

  // NUEVO: precio por posición (desde el contrato) y precio total
  association [0..1] to ZI_APROB_CON_MIX_DET_PRC as _Prc  on  $projection.Consecutivo     = _Prc.Consecutivo
                                                         and $projection.Pais            = _Prc.Pais
                                                         and $projection.PosItemContrato = _Prc.PosItemContrato
                                                         and $projection.Posicion        = _Prc.Posicion
                                                         and $projection.PoItem          = _Prc.PoItem
                                                         and $projection.SubItem         = _Prc.SubItem
                                                         and $projection.SerialNum       = _Prc.SerialNum
{
  key Consecutivo,
  key Pais,
  key PosItemContrato,
  key Posicion,
  key PoItem,
  key SubItem,
  key SerialNum,
      Cantidad,
      Unit,
      CentroCostos,
      Iva,
      Distribucion,
      DocumentoCompras,
      TipoImputacion,
      IndicadorPep,
      Moneda,
      Precio,
      NumSolped,
      NumPosSolped,
      PurchaseContractNumber,
      _PCItem.PurchaseContractItemText as MaterialText,

      /* ===== NUEVO: material y precios de la posición ===== */
      _Prc.Material                    as Material,
      _Prc.Moneda                      as MonedaPrecio,
      @Semantics.amount.currencyCode: 'MonedaPrecio'
      _Prc.Precio                      as PrecioPosicion,
      @Semantics.amount.currencyCode: 'MonedaPrecio'
      _Prc.PrecioTotal                 as PrecioTotal,

      /* Associations */
      _PCItem,
      _base,
      _Header : redirected to parent ZC_APROB_CON_MIX
}
