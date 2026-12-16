@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Aprob. contratos mixtos - Precio por posición'
@Metadata.ignorePropagatedAnnotations: true
/*+[hideWarning] { "IDS" : [ "CARDINALITY_CHECK" ] } */
// Precio por posición: el de la tabla de detalle (ZTMM_DET_CONT) si es distinto de 0;
// si es 0, el de la posición del CONTRATO (aún no existe pedido).
// Precio total = cantidad x precio (/ cantidad base, solo cuando el precio viene del contrato).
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

      // Precio: tabla de detalle si <> 0; si no, el del contrato
      @Semantics.amount.currencyCode: 'Moneda'
      cast( case when Det.Precio is not null and Det.Precio <> 0
                 then cast( Det.Precio as abap.dec(13,2) )
                 else cast( coalesce( cast( Ctr.ContractNetPriceAmount as abap.dec(13,2) ), 0 ) as abap.dec(13,2) )
            end as abap.curr(13,2) ) as Precio,

      // Precio total de la posición
      @Semantics.amount.currencyCode: 'Moneda'
      cast( case when Det.Precio is not null and Det.Precio <> 0
                 // Precio de la tabla de detalle: cantidad x precio
                 then cast( Det.Cantidad as abap.dec(15,3) ) * cast( Det.Precio as abap.dec(13,2) )
                 // Precio del contrato: cantidad x precio / cantidad base de precio
                 else division( cast( Det.Cantidad as abap.dec(15,3) )
                                * cast( coalesce( cast( Ctr.ContractNetPriceAmount as abap.dec(13,2) ), 0 ) as abap.dec(13,2) ),
                                case when Ctr.NetPriceQuantity is null or Ctr.NetPriceQuantity = 0
                                     then cast( 1 as abap.dec(13,3) )
                                     else cast( Ctr.NetPriceQuantity as abap.dec(13,3) ) end,
                                2 )
            end as abap.curr(23,2) ) as PrecioTotal
}
