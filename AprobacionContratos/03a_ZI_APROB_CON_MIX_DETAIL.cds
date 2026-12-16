@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interfaz de detalle de posiciones de solicitudes'
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
define view entity ZI_APROB_CON_MIX_DETAIL
  as select from ZR_TMM_DET_CONT as Detail

  association to parent ZI_APROB_CON_MIX as _Header on  $projection.Consecutivo            = _Header.Consecutive
                                                    and $projection.PurchaseContractNumber = _Header.PurchaseContractNumber

  association to I_PurchaseContractItem as _PCItem
    on $projection.PurchaseContractNumber = _PCItem.PurchaseContract and Detail.PosItemContrato = _PCItem.PurchaseContractItem

  // NUEVO: precio por posición y precio total (ver ZI_APROB_CON_MIX_DET_PRC)
  association [0..1] to ZI_APROB_CON_MIX_DET_PRC as _Prc on  _Prc.Consecutivo     = Detail.Consecutivo
                                                         and _Prc.Pais            = Detail.Pais
                                                         and _Prc.PosItemContrato = Detail.PosItemContrato
                                                         and _Prc.Posicion        = Detail.Posicion
                                                         and _Prc.PoItem          = Detail.PoItem
                                                         and _Prc.SubItem         = Detail.SubItem
                                                         and _Prc.SerialNum       = Detail.SerialNum
{
  key Detail.Consecutivo,
  key Detail.Pais,
  key Detail.PosItemContrato,
  key Detail.Posicion,
  key Detail.PoItem,
  key Detail.SubItem,
  key Detail.SerialNum,
      @Semantics.quantity.unitOfMeasure : 'Unit'
      Detail.Cantidad,
      Detail.Unit,
      Detail.CentroCostos,
      Detail.Iva,
      Detail.Distribucion,
      Detail.DocumentoCompras,
      Detail.TipoImputacion,
      Detail.IndicadorPep,
      Detail.Moneda,
      @Semantics.amount.currencyCode: 'moneda'
      Detail.Precio,
      Detail.NumSolped,
      Detail.NumPosSolped,
      Detail.Createdby,
      Detail.Createdat,
      Detail.Lastchangedby,
      Detail.Lastchangedat,
      Detail.Locallastchanged,

      _Header.PurchaseContractNumber as PurchaseContractNumber,

      /* ===== NUEVO: material y precios de la posición (solo lectura) ===== */
      _Prc.Material                  as Material,
      _Prc.Moneda                    as MonedaPrecio,
      @Semantics.amount.currencyCode: 'MonedaPrecio'
      _Prc.Precio                    as PrecioPosicion,
      @Semantics.amount.currencyCode: 'MonedaPrecio'
      _Prc.PrecioTotal               as PrecioTotal,

      _Header,
      _PCItem
}
