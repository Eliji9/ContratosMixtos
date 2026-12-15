@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Contratos mixtos - Precio total por consecutivo'
@Metadata.ignorePropagatedAnnotations: true
// Suma del precio total de las posiciones (cantidad x precio del pedido)
// para mostrarlo en la cabecera del reporte.
define view entity ZI_REP_APR_CONT_DET_TOT
  as select from ZI_REP_APR_CONT_DET
{
  key Consecutivo,
  key Pais,
      sum( cast( PrecioTotal as abap.dec(23,2) ) ) as PrecioTotal
}
group by
  Consecutivo,
  Pais
