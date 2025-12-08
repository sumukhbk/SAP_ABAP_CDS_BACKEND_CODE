

CLASS zcl_bsh_sbk_amdp_airport DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_amdp_marker_hdb .
    INTERFACES if_oo_adt_classrun .



    CLASS-METHODS airport_data AMDP OPTIONS  CDS SESSION CLIENT i_mandt "use i_mandt for client dependent and pass the parameter value in the implementation
      IMPORTING
        VALUE(i_mandt) TYPE SYMANDT
        VALUE(airport_id) TYPE /dmo/airport_id
      EXPORTING
        VALUE(res)        TYPE /dmo/airport_name.

  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_bsh_sbk_amdp_airport IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

    zcl_bsh_sbk_amdp_airport=>airport_data(
      EXPORTING
           i_mandt = '010'
          airport_id = 'JFK'
      IMPORTING
          res = DATA(res)
    ).

    out->write(
      EXPORTING
        data   = res
*      name   =
*    RECEIVING
*      output =
    ).

  ENDMETHOD.
  METHOD airport_data BY DATABASE PROCEDURE FOR HDB LANGUAGE SQLSCRIPT
    USING /dmo/airport.

    SELECT name into res from "/DMO/AIRPORT" where airport_id = :airport_id;

  ENDMETHOD.

ENDCLASS.
