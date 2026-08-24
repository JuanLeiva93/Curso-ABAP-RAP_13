CLASS zcl_test_instrumentos_13 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_TEST_INSTRUMENTOS_13 IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

  DATA(lo_guitarra_13) = NEW zcl_guitarra_13( i_marca = 'Yamaha' i_num_cuerdas = 6 ).
  DATA(lo_piano_13) = NEW zcl_piano_13( i_marca = ' Roland' electrico = abap_true ).

  DATA(lv_afinar) = lo_guitarra_13->afinar_cuerda( i_cuerda = 8 ).
    IF lv_afinar = abap_true.
  out->write( 'Cuerda afinada' ).
    ELSE.
  out->write( 'Cuerda no afinada' ).
  ENDIF.

  lv_afinar = lo_guitarra_13->afinar_cuerda( i_cuerda = 3 ).
      IF lv_afinar = abap_true.
  out->write( 'Cuerda afinada' ).
    ELSE.
  out->write( 'Cuerda no afinada' ).
  ENDIF.

  DATA(lv_pedalear) = lo_piano_13->pedalear(  ).
      IF lv_pedalear = abap_true.
  out->write( 'Pedaleo activado' ).
    ELSE.
  out->write( 'Pedaleo no activado' ).
  ENDIF.

  lo_piano_13->registrar_practica( 2 ).
  out->write( 'Se ha registrado la práctica' ).

  lv_pedalear = lo_piano_13->pedalear(  ).
        IF lv_pedalear = abap_true.
  out->write( 'Pedaleo activado' ).
    ELSE.
  out->write( 'Pedaleo no activado' ).
  ENDIF.

  lo_guitarra_13->registrar_practica( 1 ).
    out->write( 'Se ha registrado la práctica' ).

  DATA(lv_consulta_guitarra) = lo_guitarra_13->consultar_horas_uso(  ).
    out->write(  | Se ha tocado la guitarra un total de: { lv_consulta_guitarra } horas.|  ).

  DATA(lv_consulta_piano) = lo_piano_13->consultar_horas_uso(  ).
    out->write( | Se ha tocado el piano un total de: { lv_consulta_piano } horas.| ).


  ENDMETHOD.
ENDCLASS.
