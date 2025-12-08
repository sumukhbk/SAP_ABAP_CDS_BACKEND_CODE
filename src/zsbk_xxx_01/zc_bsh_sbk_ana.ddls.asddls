@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'SalesConsumption,ForAnalyticUseCase'
@Metadata.ignorePropagatedAnnotations: false
@VDM.viewType: #COMPOSITE
@Analytics.query: true
define view entity ZC_BSH_SBK_ANA
  as select from ZI_BSH_SBK_CUBE
{
      @AnalyticsDetails.query.axis:  #ROWS
  key Customer,
  key OrderID,
  key Country,
  key category,
  key product,
      amount,
      @AnalyticsDetails.query.axis: #COLUMNS
      @Consumption.filter.defaultValue: 'INR'
      @Consumption.filter.selectionType: #SINGLE
      currency,
      quantity,
      @AnalyticsDetails.query.axis: #COLUMNS
      @Consumption.filter.defaultValue: 'EA'
      @Consumption.filter.selectionType: #SINGLE
      Unit
}
