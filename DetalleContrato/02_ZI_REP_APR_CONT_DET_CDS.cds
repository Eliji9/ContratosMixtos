@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Detalle de contratos mixtos - Básica'
@Metadata.ignorePropagatedAnnotations: true
/*+[hideWarning] { "IDS" : [ "CARDINALITY_CHECK" ] } */
define view entity ZI_REP_APR_CONT_DET
  as select from ztmm_det_cont as Det

    // Cabecera: aquí está el pedido de compra real (en el detalle EBELN es el contrato)
    left outer to one join ztmm_h_cot              as Cab on  Cab.zcont_consec = Det.consecutivo

    // Posición del pedido (Tier 1: I_PurchaseOrderItemAPI01).
    // En el detalle EBELP es la POSICIÓN DEL CONTRATO (10, 20...); el pedido numera
    // sus posiciones 1, 2... Se cruza por la referencia al contrato de cada posición.
    left outer to one join I_PurchaseOrderItemAPI01 as PoItm on  PoItm.PurchaseOrder        = Cab.ebeln
                                                            and PoItm.PurchaseContractItem = Det.ebelp
    // Nombre del material en el idioma del usuario (Tier 1: I_ProductText)
    left outer to one join I_ProductText            as Txt   on  Txt.Product  = PoItm.Material
                                                            and Txt.Language = $session.system_language

    // Historial del pedido (Tier 1: I_PurchaseOrderHistoryAPI01)
    left outer to one join ZI_REP_APR_CONT_HIST_WE  as We  on  We.PurchaseOrder     = Cab.ebeln
                                                          and We.PurchaseOrderItem = PoItm.PurchaseOrderItem
    left outer to one join ZI_REP_APR_CONT_HIST_SES as Ses on  Ses.PurchaseOrder     = Cab.ebeln
                                                          and Ses.PurchaseOrderItem = PoItm.PurchaseOrderItem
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
      Det.moneda            as Moneda,
      @Semantics.amount.currencyCode: 'Moneda'
      Det.precio            as Precio,
      Det.iva               as Iva,
      Det.centro_costos     as CentroCostos,
      Det.indicador_pep     as IndicadorPep,
      Det.num_solped        as NumSolped,
      Det.num_pos_solped    as NumPosSolped,
      Det.ebeln             as Contrato,
      Cab.ebeln             as PedidoCompra,
      PoItm.PurchaseOrderItem as PosicionPedido,

      // Material de la posición del pedido; si no tiene texto en el idioma
      // del usuario se muestra el texto de la posición del pedido
      PoItm.Material        as Material,
      cast( coalesce( Txt.ProductName, PoItm.PurchaseOrderItemText ) as abap.char(40) ) as NombreMaterial,

      // Documentos leídos del historial del pedido (funciona también para
      // consecutivos antiguos, sin depender de MBLNR_MIGO / MBLNR_SERV)
      case when Ses.HojaServicio is null then We.DocMaterial end as MblnrMigo,
      case when Ses.HojaServicio is not null then We.DocMaterial end as MblnrServicio,
      Ses.HojaServicio      as HojaServicio,

      Det.createdby         as CreatedBy,
      Det.createdat         as CreatedAt,
      Det.lastchangedby     as LastChangedBy,
      Det.lastchangedat     as LastChangedAt
}
