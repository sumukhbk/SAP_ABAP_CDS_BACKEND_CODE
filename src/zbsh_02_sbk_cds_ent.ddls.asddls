@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'cds entity for BPA'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZBSH_02_SBK_CDS_ENT
  with parameters
    p_cntry : abap.char(4)
  as select from zbsh_sbk_bpa
{
  key bp_id        as BpId,
      --data expression language
      case bp_role
      when '01' then 'Customer'
      when '02' then 'Supplier'
      else 'none'
          end      as BpRole,
      company_name as CompanyName,
      street       as Street,
      country      as Country,
      region       as Region,
      city         as City
}
where
  country = $parameters.p_cntry
