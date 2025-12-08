@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'booking suppl processor'
@Metadata.ignorePropagatedAnnotations: false
@Metadata.allowExtensions: true
define view entity ZBSH_SBK_BOOKSUPPL_PROCESSOR
  as projection on ZBSH_SBK_BOOKSUPPL
{
  key TravelId,
  key BookingId,
  key BookingSupplementId,
      SupplementId,
      Price,
      CurrencyCode,
      LastChangedAt,
      /* Associations */
      _booking : redirected to parent ZBSH_SBK_BOOK_PROCESSOR,
      _product,
      _supplementText,
      _travel  : redirected to ZBSH_SBK_TRAVEL_PROCESSOR
}
