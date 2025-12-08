@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Booking supplement last child'
@Metadata.ignorePropagatedAnnotations: true
@VDM.viewType: #BASIC
define view entity ZBSH_SBK_BOOKSUPPL
  as select from /dmo/booksuppl_m
  association        to parent ZBSH_SBK_BOOKING as _booking        on  $projection.BookingId = _booking.BookingId
                                                                   and $projection.TravelId  = _booking.TravelId
  association [1..1] to ZBSH_SBK_TRAVEL         as _travel         on  $projection.TravelId = _travel.TravelId
  association [1..1] to /DMO/I_Supplement       as _product        on  $projection.SupplementId = _product.SupplementID
  association [1..*] to /DMO/I_SupplementText   as _supplementText on  $projection.SupplementId = _supplementText.SupplementID
{
  key /dmo/booksuppl_m.travel_id             as TravelId,
  key /dmo/booksuppl_m.booking_id            as BookingId,
  key /dmo/booksuppl_m.booking_supplement_id as BookingSupplementId,
      /dmo/booksuppl_m.supplement_id         as SupplementId,
      @Semantics.amount.currencyCode: 'CurrencyCode'
      /dmo/booksuppl_m.price                 as Price,
      /dmo/booksuppl_m.currency_code         as CurrencyCode,
      /dmo/booksuppl_m.last_changed_at       as LastChangedAt,
      _booking,
      _travel,
      _product,
      _supplementText

}
