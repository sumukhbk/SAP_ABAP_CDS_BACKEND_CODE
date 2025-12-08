*"* use this source file for the definition and implementation of
*"* local helper classes, interface definitions and type
*"* declarations
CLASS zcl_earth DEFINITION.

  PUBLIC SECTION.
    METHODS start_engine RETURNING VALUE(str) TYPE string.
    METHODS leave_orbit RETURNING VALUE(str) TYPE string.

ENDCLASS.

CLASS zcl_earth IMPLEMENTATION.

  METHOD start_engine.
    str = 'Hey command, we start the count for lift off'.
  ENDMETHOD.

  METHOD leave_orbit.
    str = 'Moonshoot to Intermediate planet'.
  ENDMETHOD.

ENDCLASS.

CLASS zcl_iplanet DEFINITION.

  PUBLIC SECTION.
    METHODS  halt_around RETURNING VALUE(str) TYPE string.
    METHODS leave_orbit RETURNING VALUE(str) TYPE string.

ENDCLASS.


CLASS zcl_iplanet IMPLEMENTATION.

  METHOD halt_around.
    str = 'We are entering for solar charge'.
  ENDMETHOD.

  METHOD leave_orbit.
    str = 'Moonshot to mars'.
  ENDMETHOD.

ENDCLASS.


CLASS zcl_mars DEFINITION.

  PUBLIC SECTION.
    METHODS enter_orbit RETURNING VALUE(str) TYPE string.
    METHODS explore_mars RETURNING VALUE(str) TYPE string.

ENDCLASS.

CLASS zcl_mars IMPLEMENTATION.

  METHOD enter_orbit.
    str = 'WE have reached the mars'.
  ENDMETHOD.

  METHOD explore_mars.
    str = 'Roger we found the water on mars'.
  ENDMETHOD.

ENDCLASS.
