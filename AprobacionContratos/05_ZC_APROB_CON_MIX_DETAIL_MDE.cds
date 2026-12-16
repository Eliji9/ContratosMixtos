@Metadata.layer: #CUSTOMER
@UI.headerInfo: { typeName: 'Posición',
                  typeNamePlural: 'Posiciones',
                  title:       { type: #STANDARD, value: 'Material' },
                  description: { type: #STANDARD, value: 'MaterialText' } }
@UI.presentationVariant: [{ sortOrder: [{ by: 'PoItem',    direction: #ASC },
                                        { by: 'SerialNum', direction: #ASC }],
                            visualizations: [{ type: #AS_LINEITEM }] }]
annotate entity ZC_APROB_CON_MIX_DETAIL with
{
  @UI.facet: [{ id: 'idDetallePos', purpose: #STANDARD, type: #IDENTIFICATION_REFERENCE,
                label: 'Detalle de la posición', position: 10 }]

  /* ===== Columnas por defecto (en este orden) ===== */

  @UI.lineItem:       [{ position: 10, importance: #HIGH, label: 'Contrato' }]
  @UI.identification: [{ position: 10, label: 'Contrato' }]
  PurchaseContractNumber;

  @UI.lineItem:       [{ position: 15, importance: #HIGH, label: 'Posición' }]
  @UI.identification: [{ position: 15, label: 'Posición' }]
  PosItemContrato;

  @UI.lineItem:       [{ position: 20, importance: #HIGH, label: 'Material' }]
  @UI.identification: [{ position: 20, label: 'Material' }]
  Material;

  @UI.lineItem:       [{ position: 30, importance: #HIGH, label: 'Nombre del material' }]
  @UI.identification: [{ position: 30, label: 'Nombre del material' }]
  MaterialText;

  @UI.lineItem:       [{ position: 40, importance: #HIGH, label: 'Cantidad' }]
  @UI.identification: [{ position: 40, label: 'Cantidad' }]
  Cantidad;

  @UI.lineItem:       [{ position: 50, importance: #HIGH, label: 'Centro de costos' }]
  @UI.identification: [{ position: 50, label: 'Centro de costos' }]
  CentroCostos;

  @UI.lineItem:       [{ position: 52, importance: #HIGH, label: 'Tipo imputación' }]
  @UI.identification: [{ position: 52, label: 'Tipo imputación' }]
  TipoImputacion;

  @UI.lineItem:       [{ position: 54, importance: #HIGH, label: 'Ind. impuestos' }]
  @UI.identification: [{ position: 54, label: 'Ind. impuestos' }]
  Iva;

  @UI.lineItem:       [{ position: 60, importance: #HIGH, label: 'Precio' }]
  @UI.identification: [{ position: 60, label: 'Precio' }]
  PrecioPosicion;

  @UI.lineItem:       [{ position: 70, importance: #HIGH, label: 'Precio total' }]
  @UI.identification: [{ position: 70, label: 'Precio total' }]
  PrecioTotal;

  /* ===== Solo en el detalle de la posición ===== */

  @UI.identification: [{ position: 110, label: 'Imputación' }]
  Posicion;

  @UI.identification: [{ position: 130, label: 'Distribución' }]
  Distribucion;

  @UI.identification: [{ position: 150, label: 'Elemento PEP' }]
  IndicadorPep;

  @UI.identification: [{ position: 160, label: 'Solicitud de pedido' }]
  NumSolped;

  @UI.identification: [{ position: 170, label: 'Pos. solicitud' }]
  NumPosSolped;

  /* ===== Técnicos / reemplazados ===== */
  @UI.hidden: true
  Consecutivo;
  @UI.hidden: true
  Pais;
  @UI.hidden: true
  PoItem;
  @UI.hidden: true
  SubItem;
  @UI.hidden: true
  SerialNum;
  @UI.hidden: true
  Unit;
  @UI.hidden: true
  DocumentoCompras;   // en ZTMM_DET_CONT guarda el contrato
  @UI.hidden: true
  Moneda;
  @UI.hidden: true
  Precio;             // de la tabla (0); reemplazado por PrecioPosicion
  @UI.hidden: true
  MonedaPrecio;
}
