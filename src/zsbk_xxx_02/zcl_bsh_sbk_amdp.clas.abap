CLASS zcl_bsh_sbk_amdp DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_amdp_marker_hdb . "which supports AMDP
    INTERFACES if_oo_adt_classrun.
    CLASS-METHODS basic_amdp AMDP OPTIONS CLIENT INDEPENDENT READ-ONLY "Must be marked as session client dependent or client independent
      IMPORTING VALUE(x)   TYPE int4
                VALUE(y)   TYPE int4
      EXPORTING VALUE(res) TYPE int4.
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_bsh_sbk_amdp IMPLEMENTATION.

  "to know ABAP engine that this method is AMDP we use BY DATABASE..."
  METHOD basic_amdp BY DATABASE PROCEDURE FOR HDB LANGUAGE SQLSCRIPT .
    --sql_script_code
    res := :x + :y;

  ENDMETHOD.

  METHOD if_oo_adt_classrun~main.
  "calling my first AMDP
    zcl_bsh_sbk_amdp=>basic_amdp(
    EXPORTING
        x = 20
        y = 30
    IMPORTING
     res = DATA(res)
        ).

    out->write(
      EXPORTING
        data   = res
*        name   =
*      RECEIVING
*        output =
    ).
  ENDMETHOD.

ENDCLASS.
