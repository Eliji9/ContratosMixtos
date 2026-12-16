@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Aprob. contratos mixtos - Precio total'
@Metadata.ignorePropagatedAnnotations: true
// Suma del precio total de las posiciones por consecutivo (para la cabecera)
define view entity ZI_APROB_CON_MIX_TOT
  as select from ZI_APROB_CON_MIX_DET_PRC
{
  key Consecutivo,
      Moneda,
      @Semantics.amount.currencyCode: 'Moneda'
      cast( sum( cast( PrecioTotal as abap.dec(23,2) ) ) as abap.curr(23,2) ) as PrecioTotal
}
group by
  Consecutivo,
  Moneda
