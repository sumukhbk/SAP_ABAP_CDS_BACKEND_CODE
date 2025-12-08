@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'sales composite view'
@Metadata.ignorePropagatedAnnotations: false
@VDM.viewType: #COMPOSITE
@Analytics.dataCategory: #FACT
define view entity ZI_BSH_SBK_CO_S
  as select from ZI_BSH_SBK_SALES as _salesh
  association of many to one ZI_BSH_SBK_BPA as _businesspartner on $projection.Buyer = _businesspartner.BpId
{
  key _salesh.OrderID,
      _salesh.Orderno,
      _salesh.Buyer,
      _salesh.ProductID,
      _salesh.Amount,
      _salesh.currency,
      _salesh.quantity,
      _salesh.Unit,
      _businesspartner
}
