@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'basic interface fact data'
@Metadata.ignorePropagatedAnnotations: false
@VDM.viewType: #BASIC
@Analytics.dataCategory: #FACT
define view entity ZI_BSH_SBK_SALES
  as select from zbsh_sbk_so_hdr as _salesh
  association of one to many zbsh_sbk_so_item as _items on $projection.OrderID = _items.order_id
{
  key _salesh.order_id as OrderID,
      _salesh.order_no as Orderno,
      _salesh.buyer    as Buyer,
      _items.product   as ProductID,
      @Semantics.amount.currencyCode: 'currency'
      _items.amount    as Amount,
      _items.currency  as currency,
      @Semantics.quantity.unitOfMeasure: 'unit'
      _items.qty       as quantity,
      _items.uom       as Unit
}
