CLASS zcl_ascensor_13 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

  METHODS:
          constructor IMPORTING i_planta_max TYPE i
                                 i_peso_max TYPE i,
          entrar_peso IMPORTING i_kilos TYPE i,
          vaciar,
          mover_planta IMPORTING i_destino TYPE i
                       RETURNING VALUE(rv_accion) TYPE abap_bool.


  PROTECTED SECTION.
  PRIVATE SECTION.

  DATA: planta_actual TYPE i,
        planta_max TYPE i,
        peso_max TYPE i,
        peso_actual TYPE i,
        bloqueado TYPE abap_bool.

ENDCLASS.



CLASS ZCL_ASCENSOR_13 IMPLEMENTATION.


  METHOD constructor.
        planta_actual = 0.
        planta_max = i_planta_max.
        peso_max = i_peso_max.
        peso_actual = 0.
        bloqueado = abap_false.
  ENDMETHOD.


  METHOD entrar_peso.
    IF bloqueado = abap_false.
        IF peso_actual + i_kilos <= peso_max.
           peso_actual += i_kilos.
        ELSE.
           bloqueado = abap_true.
        ENDIF.
    ENDIF.
  ENDMETHOD.


  METHOD vaciar.
        peso_actual = 0.
        bloqueado = abap_false.
  ENDMETHOD.


  METHOD mover_planta.
        IF i_destino >= 0 AND i_destino <= planta_max.
        planta_actual = i_destino.
        rv_accion = abap_true.
        ELSE.
        rv_accion = abap_false.
        ENDIF.
  ENDMETHOD.
ENDCLASS.
