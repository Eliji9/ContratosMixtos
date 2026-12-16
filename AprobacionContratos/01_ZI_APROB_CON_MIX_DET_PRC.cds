@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Aprob. contratos mixtos - Precio por posición'
@Metadata.ignorePropagatedAnnotations: true
/*+[hideWarning] { "IDS" : [ "CARDINALITY_CHECK" ] } */
// Precio por posición tomado de la posición del CONTRATO (aún no existe pedido)
// y precio total = cantidad x precio / cantidad base de precio.
define view entity ZI_APROB_CON_MIX_DET_PRC
  as select from ZR_TMM_DET_CONT as Det

    // Cabecera del consecutivo: contrato y moneda
    left outer to one join ZR_TMM_H_COT           as Cab on  Cab.ZcontConsec = Det.Consecutivo

    // Posición del contrato (Tier 1: I_PurchaseContractItem)
    left outer to one join I_PurchaseContractItem as Ctr on  Ctr.PurchaseContract     = Cab.Konnr
                                                        and Ctr.PurchaseContractItem = Det.PosItemContrato
{
  key Det.Consecutivo,
  key Det.Pais,
  key Det.PosItemContrato,
  key Det.Posicion,
  key Det.PoItem,
  key Det.SubItem,
  key Det.SerialNum,

      Ctr.Material                 as Material,
      Cab.Waers                    as Moneda,

      @Semantics.amount.currencyCode: 'Moneda'
      Ctr.ContractNetPriceAmount   as Precio,

      @Semantics.amount.currencyCode: 'Moneda'
      cast( division( cast( Det.Cantidad as abap.dec(15,3) )
                      * cast( Ctr.ContractNetPriceAmount as abap.dec(13,2) ),
                      case when Ctr.NetPriceQuantity is null or Ctr.NetPriceQuantity = 0
                           then cast( 1 as abap.dec(13,3) )
                           else cast( Ctr.NetPriceQuantity as abap.dec(13,3) ) end,
                      2 ) as abap.curr(23,2) ) as PrecioTotal
}
