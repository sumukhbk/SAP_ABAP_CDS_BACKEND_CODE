CLASS lhc_ZSBK_DD_SRV_DUR01 DEFINITION INHERITING FROM cl_abap_behavior_handler.
  PRIVATE SECTION.

    METHODS get_instance_authorizations FOR INSTANCE AUTHORIZATION
      IMPORTING keys REQUEST requested_authorizations FOR zsbk_dd_srv_dur01 RESULT result.

ENDCLASS.

CLASS lhc_ZSBK_DD_SRV_DUR01 IMPLEMENTATION.

  METHOD get_instance_authorizations.
  ENDMETHOD.

ENDCLASS.
