CLASS zcl_test_taller_bicis_13 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_TEST_TALLER_BICIS_13 IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

 DATA(lo_taller_13) = NEW zcl_taller_bicis_13( ).

    DATA(lv_id) = lo_taller_13->registrar_reparacion(
                    i_cliente = 'Juan Leiva'
                    i_averia  = 'Faro delantero fundido' ).

    out->write( |Reparación registrada con ID: { lv_id }| ).

  ENDMETHOD.
ENDCLASS.
