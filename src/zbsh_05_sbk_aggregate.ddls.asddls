@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Aggregate data'
@Metadata.ignorePropagatedAnnotations: false
define view entity ZBSH_05_SBK_AGGREGATE
  as select from ZBSH_04_SBK_JOIN
{
  key  CompanyName,
  key  Country,
       @Semantics.amount.currencyCode: 'currencycode'
       sum(grossamount) as Totalsales,
       currencycode
}
group by
  CompanyName,
  Country,
  currencycode
