@Metadata.layer: #CUSTOMER
@UI.headerInfo: { typeName: 'Posición',
                  typeNamePlural: 'Detalle del contrato',
                  title:       { type: #STANDARD, value: 'Ebelp' },
                  description: { type: #STANDARD, value: 'TipoImputacion' } }
@UI.presentationVariant: [{ sortOrder: [{ by: 'Ebelp',     direction: #ASC },
                                        { by: 'SerialNum', direction: #ASC }],
                            visualizations: [{ type: #AS_LINEITEM }] }]
annotate entity ZC_REP_APR_CONT_DET with
{
  @UI.facet: [{ id: 'idDetallePos', purpose: #STANDARD, type: #IDENTIFICATION_REFERENCE,
                label: 'Detalle de la posición', position: 10 }]
  @UI.hidden: true
  Consecutivo;

  @UI.hidden: true
  Pais;

  @UI.lineItem:       [{ position: 10, importance: #HIGH, label: 'Pos. contrato' }]
  @UI.identification: [{ position: 10, label: 'Pos. contrato' }]
  Ebelp;

  @UI.hidden: true
  Posicion;

  @UI.lineItem:       [{ position: 12, importance: #HIGH }]
  @UI.identification: [{ position: 12 }]
  Material;

  @UI.lineItem:       [{ position: 14, importance: #HIGH }]
  @UI.identification: [{ position: 14 }]
  NombreMaterial;

  @UI.lineItem:       [{ position: 20, importance: #LOW, label: 'Pos. pedido' }]
  @UI.identification: [{ position: 20, label: 'Pos. pedido' }]
  PoItem;

  @UI.hidden: true
  SubItem;

  @UI.lineItem:       [{ position: 30, importance: #LOW, label: 'Imputación' }]
  @UI.identification: [{ position: 30, label: 'Imputación' }]
  SerialNum;

  @UI.lineItem:       [{ position: 40, importance: #MEDIUM }]
  @UI.identification: [{ position: 40 }]
  TipoImputacion;

  @UI.lineItem:       [{ position: 50, importance: #LOW }]
  @UI.identification: [{ position: 50 }]
  Distribucion;

  @UI.lineItem:       [{ position: 60, importance: #HIGH }]
  @UI.identification: [{ position: 60 }]
  Cantidad;

  @UI.hidden: true
  UnitField;

  @UI.lineItem:       [{ position: 70, importance: #MEDIUM }]
  @UI.identification: [{ position: 70 }]
  Precio;

  @UI.hidden: true
  Moneda;

  @UI.lineItem:       [{ position: 80, importance: #LOW }]
  @UI.identification: [{ position: 80 }]
  Iva;

  @UI.lineItem:       [{ position: 90, importance: #MEDIUM }]
  @UI.identification: [{ position: 90 }]
  CentroCostos;

  @UI.lineItem:       [{ position: 100, importance: #LOW }]
  @UI.identification: [{ position: 100 }]
  IndicadorPep;

  @UI.identification: [{ position: 110 }]
  NumSolped;

  @UI.identification: [{ position: 120 }]
  NumPosSolped;

  @UI.identification: [{ position: 130 }]
  Contrato;

  @UI.identification: [{ position: 135 }]
  PedidoCompra;

  @UI.identification: [{ position: 136 }]
  PosicionPedido;

  // NUEVOS: documentos generados por los jobs
  @UI.lineItem:       [{ position: 140, importance: #HIGH }]
  @UI.identification: [{ position: 140 }]
  MblnrMigo;

  @UI.lineItem:       [{ position: 150, importance: #HIGH }]
  @UI.identification: [{ position: 150 }]
  MblnrServicio;

  @UI.lineItem:       [{ position: 160, importance: #MEDIUM }]
  @UI.identification: [{ position: 160 }]
  HojaServicio;

  @UI.hidden: true
  CreatedBy;

  @UI.hidden: true
  CreatedAt;

  @UI.hidden: true
  LastChangedBy;

  @UI.hidden: true
  LastChangedAt;
}
