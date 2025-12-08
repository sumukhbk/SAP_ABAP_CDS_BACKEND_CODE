CLASS zsbk_cl_datafill DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
  INTERFACES : if_oo_adt_classrun.

  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zsbk_cl_datafill IMPLEMENTATION.
  METHOD if_oo_adt_classrun~main.
    DATA: zvar TYPE TABLE OF zsbk_crm_srv.
    DATA: zwarea TYPE zsbk_crm_srv.

    zwarea-client = '011'.
    zwarea-country = 'BE'.
    zwarea-product_id  = 'BSV0000002'.
    zwarea-intervention_type = 'INT_COM'.
    zwarea-duration = '120.000'.
    zwarea-duration_unit = 'MIN'.

    APPEND zwarea TO zvar.

    MODIFY zsbk_crm_srv FROM TABLE zvar.
  ENDMETHOD.

ENDCLASS.
