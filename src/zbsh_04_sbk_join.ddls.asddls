@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Understanding Joins'
@Metadata.ignorePropagatedAnnotations: false
define view entity ZBSH_04_SBK_JOIN
  as select from ZBSH_03_SBK_VOV as _bpa
    inner join   zbsh_sbk_so_hdr as _sales on _bpa.BpId = _sales.buyer
{
  key _bpa.BpId,
  key _sales.order_id,
      _bpa.BpRole,
      _bpa.CompanyName,
      _bpa.Street,
      _bpa.Country,
      _bpa.City,
      _sales.gross_amount  as grossamount,
      _sales.currency_code as currencycode
}
