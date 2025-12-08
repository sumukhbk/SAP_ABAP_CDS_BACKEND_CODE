@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'composite,cube for salesdata'
@Metadata.ignorePropagatedAnnotations: false
@VDM.viewType: #COMPOSITE
@Analytics.dataCategory: #CUBE
define view entity ZI_BSH_SBK_CUBE
  as select from ZI_BSH_SBK_CO_S
  association of many to one ZI_BSH_SBK_PROD as _product on $projection.product = _product.ProductId
{
  key ZI_BSH_SBK_CO_S.OrderID,
      ZI_BSH_SBK_CO_S.Orderno,
      ZI_BSH_SBK_CO_S.Buyer,
      ZI_BSH_SBK_CO_S.ProductID as product,
      @DefaultAggregation: #SUM
      ZI_BSH_SBK_CO_S.Amount                       as amount,
      ZI_BSH_SBK_CO_S.currency,
      @DefaultAggregation: #SUM
      ZI_BSH_SBK_CO_S.quantity,
      ZI_BSH_SBK_CO_S.Unit,
      /* Associations */
      ZI_BSH_SBK_CO_S._businesspartner.CompanyName as Customer,
      ZI_BSH_SBK_CO_S._businesspartner.Country     as Country,
      _product.Category                            as category,
      _product.Name                                as Name
}
