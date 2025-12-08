@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Understanding Joins'
@Metadata.ignorePropagatedAnnotations: false
define view entity ZBSH_06_SBK_ASSOCIATION
  as select from ZBSH_03_SBK_VOV as _bpa
  association [0..*] to zbsh_sbk_so_hdr as _sales on _bpa.BpId = _sales.buyer
{
  key _bpa.BpId,
      _bpa.BpRole,
      _bpa.CompanyName,
      _bpa.Street,
      _bpa.Country,
      _bpa.City,
      --exposed association
      _sales
      --ADHOC association
      //      _sales.gross_amount  as grossamount,
      //      _sales.currency_code as currencycode
}
