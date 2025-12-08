CLASS zcl_bsh_sbk_tf_amdp DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_amdp_marker_hdb .
    INTERFACES if_oo_adt_classrun .

    CLASS-METHODS get_total_sales
        FOR TABLE FUNCTION zbsh_sbk_tf_sales.


  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_bsh_sbk_tf_amdp IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.
  ENDMETHOD.
  METHOD get_total_sales BY DATABASE FUNCTION FOR HDB LANGUAGE SQLSCRIPT
  USING zbsh_sbk_bpa zbsh_sbk_so_hdr.

    RETURN select _bpa.client,
               _bpa.company_name,
               sum(  _so.gross_amount ) as total_sales,
               _so.currency_code as currencycode,
               rank(  ) over (  order by sum(  _so.gross_amount  ) desc ) as customer_rank
                from zbsh_sbk_bpa as _bpa
    inner join  zbsh_sbk_so_hdr as _so
    on _bpa.bp_id = _so.buyer
    group by _bpa.client,
    _bpa.company_name, _so.currency_code;

  endmethod.

ENDCLASS.
