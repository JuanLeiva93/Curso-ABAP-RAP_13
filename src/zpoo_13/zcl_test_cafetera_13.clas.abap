CLASS zcl_test_cafetera_13 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_TEST_CAFETERA_13 IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

  DATA(lo_cafetera_13) = NEW zcl_cafetera_13( c_agua = 600 ).

  DO 3 TIMES.
  lo_cafetera_13->preparar_cafe(  ).
  ENDDO.

  out->write( |Cafetera = { lo_cafetera_13->consultar_agua(  ) }| ).

  ENDMETHOD.
ENDCLASS.
