@Metadata.layer: #CUSTOMER
@UI.headerInfo: { typeName: 'Posición',
                  typeNamePlural: 'Detalle del contrato',
                  title:       { type: #STANDARD, value: 'Material' },
                  description: { type: #STANDARD, value: 'NombreMaterial' } }
@UI.presentationVariant: [{ sortOrder: [{ by: 'PoItem', direction: #ASC },
                                        { by: 'SerialNum', direction: #ASC }],
                            visualizations: [{ type: #AS_LINEITEM }] }]
annotate entity ZC_REP_APR_CONT_DET with
{
  @UI.facet: [{ id: 'idDetallePos', purpose: #STANDARD, type: #IDENTIFICATION_REFERENCE,
                label: 'Detalle de la posición', position: 10 }]

  /* ===== Columnas por defecto de la tabla (en este orden) ===== */

  @UI.lineItem:       [{ position: 10, importance: #HIGH }]
  @UI.identification: [{ position: 10 }]
  Contrato;

  @UI.lineItem:       [{ position: 12, importance: #HIGH, label: 'Pos. contrato' }]
  @UI.identification: [{ position: 12, label: 'Pos. contrato' }]
  Ebelp;

  @UI.lineItem:       [{ position: 14, importance: #HIGH }]
  @UI.identification: [{ position: 14 }]
  PedidoCompra;

  @UI.lineItem:       [{ position: 16, importance: #HIGH, label: 'Pos. pedido' }]
  @UI.identification: [{ position: 16, label: 'Pos. pedido' }]
  PosicionPedido;

  @UI.lineItem:       [{ position: 30, importance: #HIGH }]
  @UI.identification: [{ position: 30 }]
  Material;

  @UI.lineItem:       [{ position: 40, importance: #HIGH }]
  @UI.identification: [{ position: 40 }]
  NombreMaterial;

  @UI.lineItem:       [{ position: 60, importance: #HIGH }]
  @UI.identification: [{ position: 60 }]
  DocMaterial;

  @UI.lineItem:       [{ position: 70, importance: #HIGH }]
  @UI.identification: [{ position: 70 }]
  HojaServicio;

  @UI.lineItem:       [{ position: 80, importance: #HIGH }]
  @UI.identification: [{ position: 80 }]
  Cantidad;

  @UI.lineItem:       [{ position: 90, importance: #HIGH }]
  @UI.identification: [{ position: 90 }]
  CentroCostos;

  @UI.lineItem:       [{ position: 95, importance: #HIGH }]
  @UI.identification: [{ position: 95 }]
  Precio;

  @UI.lineItem:       [{ position: 97, importance: #HIGH }]
  @UI.identification: [{ position: 97 }]
  PrecioTotal;

  /* ===== Solo en el detalle de la posición (se pueden agregar con ⚙) ===== */

  @UI.identification: [{ position: 105, label: 'Pos. detalle' }]
  PoItem;

  @UI.identification: [{ position: 110, label: 'Imputación' }]
  SerialNum;

  @UI.lineItem:       [{ position: 93, importance: #HIGH, label: 'Tipo imputación' }]
  @UI.identification: [{ position: 93, label: 'Tipo imputación' }]
  TipoImputacion;

  @UI.identification: [{ position: 130 }]
  Distribucion;


  @UI.lineItem:       [{ position: 92, importance: #HIGH, label: 'Ind. impuestos' }]
  @UI.identification: [{ position: 92, label: 'Ind. impuestos' }]
  Iva;

  @UI.identification: [{ position: 160 }]
  IndicadorPep;

  @UI.identification: [{ position: 170 }]
  NumSolped;

  @UI.identification: [{ position: 180 }]
  NumPosSolped;

  /* ===== Técnicos ===== */
  @UI.hidden: true
  Consecutivo;
  @UI.hidden: true
  Pais;
  @UI.hidden: true
  Posicion;
  @UI.hidden: true
  SubItem;
  @UI.hidden: true
  UnitField;
  @UI.hidden: true
  Moneda;
  @UI.hidden: true
  CreatedBy;
  @UI.hidden: true
  CreatedAt;
  @UI.hidden: true
  LastChangedBy;
  @UI.hidden: true
  LastChangedAt;
}
