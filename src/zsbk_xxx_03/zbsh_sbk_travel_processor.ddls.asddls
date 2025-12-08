@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Travel processor root entity'
@Metadata.ignorePropagatedAnnotations: false
@Metadata.allowExtensions: true
define root view entity ZBSH_SBK_TRAVEL_PROCESSOR
  as projection on ZBSH_SBK_TRAVEL
{
  key     TravelId,
          AgencyId,
          CustomerId,
          BeginDate,
          EndDate,
          BookingFee,
          TotalPrice,
          CurrencyCode,
          Description,
          OverallStatus,
          CreatedBy,
          CreatedAt,
          LastChangedBy,
          LastChangedAt,
          AgencyName,
          CustomerName,
          Statusdescription,
          Iconcolor,
          /* Associations */
          _agency,
          _booking : redirected to composition child ZBSH_SBK_BOOK_PROCESSOR,
          _currency,
          _customer,
          _status,
          @ObjectModel.virtualElementCalculatedBy: 'ABAP:ZCL_BSH_SBK_VE_CACL'
          @EndUserText.label: 'CO2 Tax'
  virtual CO2Tax         : abap.int4,
          @ObjectModel.virtualElementCalculatedBy: 'ABAP:ZCL_BSH_SBK_VE_CACL'
          @EndUserText.label: 'Week Day'
  virtual dayOfTheFlight : abap.char( 9 )
}
