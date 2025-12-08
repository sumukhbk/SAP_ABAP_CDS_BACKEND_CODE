@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'data definition on table ZSBK_CRM_SRV'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
@UI.headerInfo: { typeName: 'Service Duration Detail',
                    typeNamePlural: 'Service Duration Details' }
define root view entity ZSBK_DD_SRV_DUR01
  as select from zsbk_crm_srv
  composition [1..1] of ZSBK_DD_SRV_DUR02  as _secondsrvdur
  association [1..*] to ZSBK_DD_SRV_DUR02 as _srvdur01 on  $projection.Country   = _srvdur01.Country
                                                        and $projection.ProductId = _srvdur01.ProductId
{
      @UI.facet: [{
          id: 'srv_dur',
          purpose: #STANDARD,
          type: #IDENTIFICATION_REFERENCE,
          position: 10,
          label: 'Service duration'
      }]
      @UI.lineItem: [{ position: 10, label: 'Country' }]
      @UI.identification: [{ position: 10 , label: 'Country'}]
  key country           as Country,
      @UI.identification: [{ position: 20, label: 'Product ID' }]
      @UI.lineItem: [{ position: 20, label : 'Product ID' }]
  key product_id        as ProductId,
      @UI.identification: [{ position: 30 , label: 'Intervention Type'}]
      @UI.lineItem: [{ position: 30, label: 'Intervention Type' }]
  key intervention_type as InterventionType,
      @UI.identification: [{ position: 40 , label:'Duration'}]
      @UI.lineItem: [{ position: 40, label: 'Duration' }]
      @Semantics.quantity.unitOfMeasure: 'durationunit'
      duration          as Duration,
      @UI.identification: [{ position: 50, label: 'Duration Unit' }]
      @UI.lineItem: [{ position: 50, label: 'Duration Unit' }]
      duration_unit     as DurationUnit,
      _secondsrvdur,
      _srvdur01
}
