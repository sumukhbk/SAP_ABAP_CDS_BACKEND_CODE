@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Managed Travel root entity'
@Metadata.ignorePropagatedAnnotations: true
@VDM.viewType: #BASIC
define root view entity ZBSH_SBK_TRAVEL
  as select from /dmo/travel_m
  composition [0..*] of ZBSH_SBK_BOOKING            as _booking
  association of one to one /DMO/I_Agency           as _agency   on $projection.AgencyId = _agency.AgencyID
  association of one to one /DMO/I_Customer         as _customer on $projection.CustomerId = _customer.CustomerID
  association of one to one I_Currency              as _currency on $projection.CurrencyCode = _currency.Currency
  association of one to one /DMO/I_Travel_Status_VH as _status   on $projection.OverallStatus = _status.TravelStatus

{
      @ObjectModel.text.element: [ 'Description' ]
  key travel_id           as TravelId,
      _agency.Name        as AgencyName,
      @ObjectModel.text.element: [ 'AgencyName' ]
      @Consumption.valueHelpDefinition: [{
      entity.name: '/DMO/I_Agency',
      entity.element: 'AgencyID' }]
      agency_id           as AgencyId,
      _customer.FirstName as CustomerName,
      @ObjectModel.text.element: [ 'CustomerName' ]
      @Consumption.valueHelpDefinition: [{ entity.name: '/DMO/I_Customer',
      entity.element: 'CustomerID' }]
      customer_id         as CustomerId,
      begin_date          as BeginDate,
      end_date            as EndDate,
      @Semantics.amount.currencyCode: 'CurrencyCode'
      booking_fee         as BookingFee,
      @Semantics.amount.currencyCode: 'CurrencyCode'
      total_price         as TotalPrice,
      currency_code       as CurrencyCode,
      description         as Description,
      @ObjectModel.text.element: [ 'Statusdescription' ]
      @Consumption.valueHelpDefinition: [{
          entity: {
              name: '/DMO/I_Travel_Status_VH',
              element: 'TravelStatus'}
      }]
      overall_status      as OverallStatus,
      case overall_status
        when 'O' then 2
        when 'A' then 3
        when 'X' then 1
        else 1 end        as Iconcolor,
      case overall_status
      when 'O' then 'Open'
       when 'A' then 'Approved'
       when 'X' then 'Rejected'
       else 'New' end     as Statusdescription,
      @Semantics.user.createdBy: true
      created_by          as CreatedBy,
      @Semantics.systemTime.createdAt: true
      created_at          as CreatedAt,
      @Semantics.user.lastChangedBy: true
      last_changed_by     as LastChangedBy,
      @Semantics.systemDateTime.lastChangedAt: true
      last_changed_at     as LastChangedAt,
      --_association_name // Make association public
      _booking,
      _agency,
      _customer,
      _currency,
      _status

}
