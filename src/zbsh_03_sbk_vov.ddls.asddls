@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'View on View'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZBSH_03_SBK_VOV
  as select from ZBSH_01_SBK_CDS_VIEW
{
  key BpId,
      BpRole,
      CompanyName,
      Street,
      Country,
      Region,
      City
}
