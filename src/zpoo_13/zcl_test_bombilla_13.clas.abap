CLASS zcl_test_bombilla_13 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_TEST_BOMBILLA_13 IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

*  "Declaración tradicional
*  DATA lo_bombilla_13 TYPE REF TO zcl_bombilla_13.
*  CREATE OBJECT lo_bombilla_13.

  "Declaración + constructor (Nuevo método)

  DATA(lo_bombilla1_13) = NEW zcl_bombilla_13( i_potencia = 120 ).
  DATA(lo_bombilla2_13) = NEW zcl_bombilla_13( i_potencia = 60 ).

  lo_bombilla1_13->encender(  ).
  lo_bombilla2_13->encender(  ).

  out->write( |Bombilla 1 = { lo_bombilla1_13->get_encendida(  ) }| ).
  out->write( |Bombilla 2 = { lo_bombilla2_13->get_encendida( ) }| ).

  ENDMETHOD.
ENDCLASS.
