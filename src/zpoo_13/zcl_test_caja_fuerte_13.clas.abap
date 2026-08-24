CLASS zcl_test_caja_fuerte_13 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_TEST_CAJA_FUERTE_13 IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

  data(lo_caja) = NEW zcl_caja_fuerte_13( i_codigo = '1234' ).

  out->write( 'Intentos restantes = 3' ).
    IF lo_caja->esta_bloqueada(  ) = abap_true.
        out->write( 'La caja está bloqueada' ).
    ELSE.
        out->write( 'La caja NO está bloqueada' ).
    ENDIF.
        IF lo_caja->esta_bloqueada( ) = abap_false.
        return.
        ENDIF.

 out->write( 'Intentos restantes = 2' ).
    IF lo_caja->abrir( i_codigo = '1' ) = abap_true.
        out->write( 'La caja está abierta' ).
    ELSE.
        out->write( 'La caja está bloqueada' ).
    ENDIF.
        IF lo_caja->esta_bloqueada( ) = abap_false.
        return.
        ENDIF.


 out->write( 'Intentos restantes = 1' ).
    IF lo_caja->abrir( i_codigo = '1234' ) = abap_true.
        out->write( 'La caja está abierta' ).
    ELSE.
        out->write( 'La caja está bloqueada' ).
    ENDIF.
            IF lo_caja->esta_bloqueada( ) = abap_false.
        return.
        ENDIF.

 out->write( 'Intentos restantes = 0' ).
    IF lo_caja->abrir( i_codigo = '3' ) = abap_true.
        out->write( 'La caja está abierta' ).
    ELSE.
        out->write( 'Demasiados intentos fallidos. Se ha bloqueado la caja' ).
    ENDIF.
            IF lo_caja->esta_bloqueada( ) = abap_false.
        return.
        ENDIF.

 out->write( 'Intento bueno' ).
    IF lo_caja->abrir( i_codigo = '1234' ) = abap_true.
        out->write( 'La caja está abierta' ).
    ELSE.
        out->write( 'Demasiados intentos fallidos. Se ha bloqueado la caja' ).
    ENDIF.

  ENDMETHOD.
ENDCLASS.
