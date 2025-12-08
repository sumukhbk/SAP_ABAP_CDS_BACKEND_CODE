--this is the name of HANA view and DDIC view which will get created
@AbapCatalog.sqlViewName: 'ZBSHSBKCDSVIEW'
--tell hana engine to inject all where conditions in the database
@AbapCatalog.compiler.compareFilter: true
--if we do not mark key fields in view, it will consider table keys as keys for view
--@AbapCatalog.preserveKey: true
--Authorization - securing our data
@AccessControl.authorizationCheck: #NOT_REQUIRED
--Description of the view
@EndUserText.label: 'CDS View Basics'
@Metadata.ignorePropagatedAnnotations: true
define view ZBSH_01_SBK_CDS_VIEW
  as select from zbsh_sbk_bpa
{
      -- press control + space here to load all columns
  key bp_id        as BpId,
      bp_role      as BpRole,
      company_name as CompanyName,
      street       as Street,
      country      as Country,
      region       as Region,
      city         as City
}
