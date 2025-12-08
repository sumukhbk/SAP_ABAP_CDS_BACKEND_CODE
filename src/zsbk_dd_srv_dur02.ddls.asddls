@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Child data model of ZSBK_DD_SRV_DUR01'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
define view entity ZSBK_DD_SRV_DUR02
  as select from ZSBK_DD_SRV_DUR01
  association to parent ZSBK_DD_SRV_DUR01 as _firstsrvdur on  $projection.Country          = _firstsrvdur.Country
                                                          and $projection.ProductId        = _firstsrvdur.ProductId
                                                          and $projection.InterventionType = _firstsrvdur.InterventionType
{
    @UI.lineItem: [{ position: 10, label: 'Country' }]
  key Country,
  @UI.lineItem: [{ position: 20, label : 'Product ID' }]
  key ProductId,
  @UI.lineItem: [{ position: 30, label: 'Intervention Type' }]
  key InterventionType,
  @UI.lineItem: [{ position: 40, label: 'Duration' }]
      @Semantics.quantity.unitOfMeasure: 'durationUnit'
      Duration,
      DurationUnit,
      _firstsrvdur
}
