@EndUserText.label: 'Calculate total sales with customer rank'
@ClientHandling.algorithm: #SESSION_VARIABLE
@ClientHandling.type: #CLIENT_DEPENDENT --use this or environment.systemfield:client

define table function ZBSH_SBK_TF_SALES
  with parameters
    @Environment.systemField: #CLIENT
    p_client : abap.clnt
returns
{
  client        : abap.clnt;
  company_name  : abap.char(256);
  total_sales   : abap.curr(15,2);
  currencycode  : abap.cuky( 5 );
  customer_rank : abap.int4;


}
implemented by method
  zcl_bsh_sbk_TF_AMDP=>get_total_sales;
