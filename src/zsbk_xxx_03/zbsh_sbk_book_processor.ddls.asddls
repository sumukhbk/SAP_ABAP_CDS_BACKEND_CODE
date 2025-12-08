@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'booking processor child'
@Metadata.ignorePropagatedAnnotations: false
@Metadata.allowExtensions: true
define view entity ZBSH_SBK_BOOK_PROCESSOR
  as projection on ZBSH_SBK_BOOKING
{
  key TravelId,
  key BookingId,
      BookingDate,
      CustomerId,
      CarrierId,
      ConnectionId,
      FlightDate,
      FlightPrice,
      CurrencyCode,
      BookingStatus,
      LastChangedAt,
      /* Associations */
      _bookingstatus,
      _booksuppl : redirected to composition child ZBSH_SBK_BOOKSUPPL_PROCESSOR,
      _carrier,
      _connections,
      _customer,
      _travel    : redirected to parent ZBSH_SBK_TRAVEL_PROCESSOR
}
