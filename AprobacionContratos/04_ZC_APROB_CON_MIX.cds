@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Projection aprobación contratos mixtos'
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
define root view entity ZC_APROB_CON_MIX
  provider contract transactional_query
  as projection on ZI_APROB_CON_MIX

  // NUEVO: precio total = suma de los precios totales de las posiciones
  association [0..1] to ZI_APROB_CON_MIX_TOT as _Tot on _Tot.Consecutivo = $projection.Consecutive
{
  key Consecutive,
      @UI.lineItem: [ {
      position: 20 ,
      semanticObject: 'PurchaseContract',
      semanticObjectAction: 'manage',
      type: #WITH_INTENT_BASED_NAVIGATION,
      value: 'PurchaseContractNumber'
      } ]
      @Consumption.semanticObject: 'PurchaseContract'
      @Consumption.semanticObjectMapping.additionalBinding: [
         { element: 'PurchaseContract',       localElement: 'PurchaseContractNumber' }
       ]
  key PurchaseContractNumber,
      ScannerUser,
      ScannerUserName,
      CreationDate,
      Supplier,
      SupplierName,
      Approver1,
      ApproverName1,
      Approver2,
      ApproverName2,
      DeliverState,
      ApprovalsRequired,
      HeaderText,
      Observaciones,
      NotaCriticality,
      NotaStatus,

      /* ===== NUEVO: precio total de la solicitud ===== */
      _Tot.Moneda      as MonedaTotal,
      @Semantics.amount.currencyCode: 'MonedaTotal'
      _Tot.PrecioTotal as PrecioTotal,

      _DETAILS : redirected to composition child ZC_APROB_CON_MIX_DETAIL
}
