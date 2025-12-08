@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Dimension product Basic Interface'
@Metadata.ignorePropagatedAnnotations: true
@VDM.viewType: #BASIC
@Analytics.dataCategory: #DIMENSION
--@Analytics.dataExtraction: { enabled: true }
define view entity ZI_BSH_SBK_PROD
  as select from zbsh_sbk_product
{
  key product_id as ProductId,
      name       as Name,
      category   as Category,
      price      as Price,
      currency   as Currency,
      discount   as Discount
}
