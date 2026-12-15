@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Detalle de contratos mixtos - Básica'
@Metadata.ignorePropagatedAnnotations: true
/*+[hideWarning] { "IDS" : [ "CARDINALITY_CHECK" ] } */
define view entity ZI_REP_APR_CONT_DET
  as select from ZI_REP_APR_CONT_DET_BASE as Det

    // Cabecera: aquí está el pedido de compra real (en el detalle EBELN es el contrato)
    left outer to one join ztmm_h_cot              as Cab on  Cab.zcont_consec = Det.consecutivo

    // Posición del pedido (Tier 1: I_PurchaseOrderItemAPI01).
    // EBELP del detalle es la posición del CONTRATO; la del pedido es PO_ITEM / 10.
    left outer to one join I_PurchaseOrderItemAPI01 as PoItm on  PoItm.PurchaseOrder     = Cab.ebeln
                                                            and PoItm.PurchaseOrderItem = Det.PosPedido
    // Nombre del material en el idioma del usuario (Tier 1: I_ProductText)
    left outer to one join I_ProductText            as Txt   on  Txt.Product  = PoItm.Material
                                                            and Txt.Language = $session.system_language

    // Historial del pedido (Tier 1: I_PurchaseOrderHistoryAPI01)
    left outer to one join ZI_REP_APR_CONT_HIST_WE  as We  on  We.PurchaseOrder     = Cab.ebeln
                                                          and We.PurchaseOrderItem = Det.PosPedido
    left outer to one join ZI_REP_APR_CONT_HIST_SES as Ses on  Ses.PurchaseOrder     = Cab.ebeln
                                                          and Ses.PurchaseOrderItem = Det.PosPedido
{
      // Llave técnica: todos los campos de posición/imputación
  key Det.consecutivo       as Consecutivo,
  key Det.pais              as Pais,
  key Det.ebelp             as Ebelp,
  key Det.posicion          as Posicion,
  key Det.po_item           as PoItem,
  key Det.sub_item          as SubItem,
  key Det.serial_num        as SerialNum,

      Det.tipo_imputacion   as TipoImputacion,
      Det.distribucion      as Distribucion,
      Det.unit_field        as UnitField,
      @Semantics.quantity.unitOfMeasure: 'UnitField'
      Det.cantidad          as Cantidad,
      // Precio de la posición del pedido (I_PurchaseOrderItemAPI01)
      PoItm.DocumentCurrency as Moneda,
      @Semantics.amount.currencyCode: 'Moneda'
      PoItm.NetPriceAmount   as Precio,

      // Precio total de la posición = cantidad x precio / unidad de precio
      @Semantics.amount.currencyCode: 'Moneda'
      cast( division( cast( Det.cantidad as abap.dec(15,3) )
                      * cast( PoItm.NetPriceAmount as abap.dec(13,2) ),
                      case when PoItm.NetPriceQuantity is null or PoItm.NetPriceQuantity = 0
                           then cast( 1 as abap.dec(13,3) )
                           else cast( PoItm.NetPriceQuantity as abap.dec(13,3) ) end,
                      2 ) as abap.curr(23,2) ) as PrecioTotal,
      Det.iva               as Iva,
      Det.centro_costos     as CentroCostos,
      Det.indicador_pep     as IndicadorPep,
      Det.num_solped        as NumSolped,
      Det.num_pos_solped    as NumPosSolped,
      Det.ebeln             as Contrato,
      Cab.ebeln             as PedidoCompra,
      Det.PosPedido         as PosicionPedido,

      // Material de la posición del pedido; si no tiene texto en el idioma
      // del usuario se muestra el texto de la posición del pedido
      PoItm.Material        as Material,
      cast( coalesce( Txt.ProductName, PoItm.PurchaseOrderItemText ) as abap.char(40) ) as NombreMaterial,

      // Documento de material 101 leído del historial del pedido
      // (funciona también para consecutivos antiguos)
      We.DocMaterial        as DocMaterial,
      // Sin ceros a la izquierda (0000000744 -> 744)
      cast( ltrim( Ses.HojaServicio, '0' ) as abap.char(10) ) as HojaServicio,

      Det.createdby         as CreatedBy,
      Det.createdat         as CreatedAt,
      Det.lastchangedby     as LastChangedBy,
      Det.lastchangedat     as LastChangedAt
}
