CLASS zcl_test_extintor_13 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_TEST_EXTINTOR_13 IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

  DATA(lo_extintor_13) = NEW zcl_extintor_13( c_carga = 100 ).

  DO 3 TIMES.
  lo_extintor_13->usar(  ).
  ENDDO.

  out->write( |Cantidad del extintor restante: { lo_extintor_13->consultar_carga( ) } | ).
  ENDMETHOD.
ENDCLASS.
