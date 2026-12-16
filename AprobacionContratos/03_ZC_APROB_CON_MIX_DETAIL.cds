@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Projection de detalle de solicitud'
@Metadata.allowExtensions: true
define view entity ZC_APROB_CON_MIX_DETAIL
  as projection on ZI_APROB_CON_MIX_DETAIL
  association [1..1] to ZI_APROB_CON_MIX_DETAIL as _base on  $projection.Consecutivo     = _base.Consecutivo
                                                        and $projection.Pais            = _base.Pais
                                                        and $projection.PosItemContrato = _base.PosItemContrato
                                                        and $projection.Posicion        = _base.Posicion
                                                        and $projection.PoItem          = _base.PoItem
                                                        and $projection.SubItem         = _base.SubItem
                                                        and $projection.SerialNum       = _base.SerialNum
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

      /* ===== NUEVO: vienen de ZI_APROB_CON_MIX_DETAIL ===== */
      Material,
      MonedaPrecio,
      PrecioPosicion,
      PrecioTotal,

      /* Associations */
      _PCItem,
      _base,
      _Header : redirected to parent ZC_APROB_CON_MIX
}
