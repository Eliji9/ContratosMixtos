@Metadata.layer: #CORE
@UI: {
  headerInfo: {
    typeName: 'Aprobación de contratos mixtos',
    typeNamePlural: 'Aprobación de contratos mixtos'
  }
}
annotate view ZI_APROB_CON_MIX with
{
  @UI.facet: [ {
    id: 'ConsecutiveId',
    type: #IDENTIFICATION_REFERENCE,
    label: 'Datos solicitud Orden de Compra',
    position: 10
  } ]
  @UI.lineItem: [ {
    position: 20 ,
    importance: #MEDIUM,
    label: 'Consecutivo'
  }, {
    type: #FOR_ACTION,
    dataAction: 'Approve',
    label: 'Aprobar'
  }, {
    type: #FOR_ACTION,
    dataAction: 'Reject',
    label: 'Rechazar'
  },
  {
    type: #FOR_ACTION,
    dataAction: 'seeNotes',
    label: 'Crear Nota',
    position: 10
  }
  ]
  @UI.identification: [ {
    position: 20 ,
    label: 'Consecutivo'
  }, {
    type: #FOR_ACTION,
    dataAction: 'Approve',
    label: 'Aprobar'
  }, {
    type: #FOR_ACTION,
    dataAction: 'Reject',
    label: 'Rechazar'
  } , {
    type: #FOR_ACTION,
    dataAction: 'SeeAttachment',
    label: 'Ver adjuntos'
  }, {
    type: #FOR_ACTION,
    dataAction: 'seeText',
    label: 'Ver textos'
  } ]
  Consecutive;

  // QUITADO: contractitemposition y materialtext (no existen en la cabecera;
  // la posición y el material se ven en la tabla "Posiciones")

  @UI.lineItem: [ {
    position: 30 ,
    importance: #MEDIUM,
    label: 'Número de contrato'
  } ]
  @UI.identification: [ {
    position: 30 ,
    label: 'Número de contrato'
  } ]
  PurchaseContractNumber;

  @UI.lineItem: [ {
    position: 50 ,
    importance: #MEDIUM,
    label: 'Usuario escaneador'
  } ]
  @UI.identification: [ {
    position: 50 ,
    label: 'Usuario escaneador'
  } ]
  ScannerUser;

  @UI.lineItem: [ {
    position: 60 ,
    importance: #MEDIUM,
    label: 'Nombre Usuario escaneador'
  } ]
  @UI.identification: [ {
    position: 60 ,
    label: 'Nombre Usuario escaneador'
  } ]
  ScannerUserName;

  @UI.lineItem: [ {
    position: 70 ,
    importance: #MEDIUM,
    label: 'Fecha de creación'
  } ]
  @UI.identification: [ {
    position: 70 ,
    label: 'Fecha de creación'
  } ]
  CreationDate;

  @UI.lineItem: [ {
    position: 80 ,
    importance: #MEDIUM,
    label: 'Proveedor'
  } ]
  @UI.identification: [ {
    position: 80 ,
    label: 'Proveedor'
  } ]
  Supplier;

  @UI.lineItem: [ {
    position: 90 ,
    importance: #MEDIUM,
    label: 'Nombre del Proveedor'
  } ]
  @UI.identification: [ {
    position: 90 ,
    label: 'Nombre del Proveedor'
  } ]
  SupplierName;

  @UI.lineItem: [ {
    position: 100 ,
    importance: #MEDIUM,
    label: 'Aprobador 1'
  } ]
  @UI.identification: [ {
    position: 100 ,
    label: 'Aprobador 1'
  } ]
  Approver1;

  @UI.lineItem: [ {
    position: 110 ,
    importance: #MEDIUM,
    label: 'Nombre Aprobador 1'
  } ]
  @UI.identification: [ {
    position: 110 ,
    label: 'Nombre Aprobador 1'
  } ]
  ApproverName1;

  @UI.lineItem: [ {
    position: 120 ,
    importance: #MEDIUM,
    label: 'Aprobador 2'
  } ]
  @UI.identification: [ {
    position: 120 ,
    label: 'Aprobador 2'
  } ]
  Approver2;

  @UI.lineItem: [ {
    position: 130 ,
    importance: #MEDIUM,
    label: 'Nombre Aprobador 2'
  } ]
  @UI.identification: [ {
    position: 130 ,
    label: 'Nombre Aprobador 2'
  } ]
  ApproverName2;

  /* ===== AJUSTADO: Precio total = suma de las posiciones (antes: totalprice / currency) ===== */
  @UI.lineItem: [ {
    position: 140 ,
    importance: #HIGH,
    label: 'Precio total'
  } ]
  @UI.identification: [ {
    position: 140 ,
    label: 'Precio total'
  } ]
  PrecioTotal;

  // La moneda se muestra junto al importe del Precio total
  @UI.hidden: true
  MonedaTotal;

  @UI.lineItem: [ {
    position: 160 ,
    importance: #MEDIUM,
    label: 'Estado de liberación'
  } ]
  @UI.identification: [ {
    position: 160 ,
    label: 'Estado de liberación'
  } ]
  DeliverState;

  @UI.lineItem: [ {
    position: 170 ,
    importance: #MEDIUM,
    label: 'Aprobaciones requeridas'
  } ]
  @UI.identification: [ {
    position: 170 ,
    label: 'Aprobaciones requeridas'
  } ]
  ApprovalsRequired;

  @UI.lineItem: [ {
    position: 180 ,
    importance: #MEDIUM,
    label: 'Texto de Cabecera'
  } ]
  @UI.identification: [ {
    position: 180 ,
    label: 'Texto de Cabecera'
  } ]
  @UI.multiLineText: true
  HeaderText;

  @UI.lineItem: [ {
    position: 190 ,
    importance: #MEDIUM,
    label: 'Observaciones'
  } ]
  @UI.identification: [ {
    position: 190 ,
    label: 'Observaciones'
  } ]
  @UI.multiLineText: true
  Observaciones;
}
