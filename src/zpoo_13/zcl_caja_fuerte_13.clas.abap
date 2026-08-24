CLASS zcl_caja_fuerte_13 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
    METHODS:  constructor IMPORTING i_codigo TYPE string,
      abrir IMPORTING i_codigo TYPE i RETURNING VALUE(rv_abierta) TYPE abap_bool,
      esta_bloqueada RETURNING VALUE(rv_bloqueada) TYPE abap_bool.
  PROTECTED SECTION.
  PRIVATE SECTION.

    DATA: codigo    TYPE string,
          intentos  TYPE i,
          bloqueada TYPE abap_bool.

ENDCLASS.



CLASS ZCL_CAJA_FUERTE_13 IMPLEMENTATION.


  METHOD constructor.
    codigo = i_codigo.
    bloqueada = abap_false.
  ENDMETHOD.


  METHOD abrir.
    IF bloqueada = abap_true.
      rv_abierta = abap_false.

    ELSEIF codigo = i_codigo.
      rv_abierta = abap_true.

    ELSEIF codigo <> i_codigo.
      rv_abierta = abap_false.
      intentos += 1.

      IF intentos = 3.
        bloqueada = abap_true.
      ENDIF.
    ENDIF.
  ENDMETHOD.


  METHOD esta_bloqueada.
  rv_bloqueada = abap_true.
  ENDMETHOD.
ENDCLASS.
