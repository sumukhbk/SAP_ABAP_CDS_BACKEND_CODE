@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Flight booking portion'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZBSH_SBK_FLIGHT
  as select from /dmo/flight
{
  key carrier_id                                                   as CarrierId,
  key connection_id                                                as ConnectionId,
  key flight_date                                                  as FlightDate,
      plane_type_id                                                as PlaneTypeId,
      seats_max                                                    as SeatsMax,
      seats_occupied                                               as SeatsOccupied,
      ZBSH_SBK_SF( portion => seats_occupied, total => seats_max ) as occuppationRatio //use of scalar function in CDS
}
