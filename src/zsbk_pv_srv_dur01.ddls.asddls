@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'projection view'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZSBK_PV_SRV_DUR01 provider contract transactional_query as projection on ZSBK_DD_SRV_DUR01
{
    key Country,
    key ProductId,
    key InterventionType,
    @Semantics.quantity.unitOfMeasure: 'DurationUnit'
    Duration,
    DurationUnit,
    /* Associations */
    _secondsrvdur
}
