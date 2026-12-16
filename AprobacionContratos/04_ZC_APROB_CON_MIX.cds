@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Projection aprobación contratos mixtos'
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
define root view entity ZC_APROB_CON_MIX
  provider contract transactional_query
  as projection on ZI_APROB_CON_MIX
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

      /* ===== NUEVO: viene de ZI_APROB_CON_MIX ===== */
      MonedaTotal,
      // Obligatorio aquí: la vista tiene ignorePropagatedAnnotations: true
      @Semantics.amount.currencyCode: 'MonedaTotal'
      PrecioTotal,

      _DETAILS : redirected to composition child ZC_APROB_CON_MIX_DETAIL
}
