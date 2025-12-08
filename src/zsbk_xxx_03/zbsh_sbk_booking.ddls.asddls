@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Booking child entity'
@Metadata.ignorePropagatedAnnotations: false
@VDM.viewType: #BASIC
define view entity ZBSH_SBK_BOOKING
  as select from /dmo/booking_m
  composition [0..*] of ZBSH_SBK_BOOKSUPPL           as _booksuppl
  association        to parent ZBSH_SBK_TRAVEL              as _travel on $projection.TravelId = _travel.TravelId
  association of one to one /DMO/I_Customer          as _customer      on $projection.CustomerId = _customer.CustomerID
  association of one to one /DMO/I_Carrier           as _carrier       on $projection.CarrierId = _carrier.AirlineID
  association of one to many /DMO/I_Connection       as _connections   on $projection.ConnectionId = _connections.ConnectionID
  association of one to one /DMO/I_Booking_Status_VH as _bookingstatus on $projection.BookingStatus = _bookingstatus.BookingStatus

{
  key travel_id       as TravelId,
  key booking_id      as BookingId,
      booking_date    as BookingDate,
      @Consumption.valueHelpDefinition: [{ entity.name: '/DMO/I_Customer', entity.element: 'CustomerID' }]
      customer_id     as CustomerId,
      @Consumption.valueHelpDefinition: [{ entity.name: '/DMO/I_Carrier', entity.element: 'AirlineID' }]
      carrier_id      as CarrierId,
      connection_id   as ConnectionId,
      flight_date     as FlightDate,
      flight_price    as FlightPrice,
      currency_code   as CurrencyCode,
      booking_status  as BookingStatus,
      last_changed_at as LastChangedAt,
      _travel,
      _customer,
      _carrier,
      _connections,
      _bookingstatus,
      _booksuppl
}
