CLASS zcl_piano_13 DEFINITION INHERITING FROM zcl_instrumentos_13
  PUBLIC

  CREATE PUBLIC .

  PUBLIC SECTION.

  METHODS: constructor IMPORTING i_marca TYPE string
                                 electrico TYPE abap_bool,
           pedalear RETURNING VALUE(rv_accion) TYPE abap_bool.

  PROTECTED SECTION.
  PRIVATE SECTION.

  DATA: electrico TYPE abap_bool.

ENDCLASS.



CLASS ZCL_PIANO_13 IMPLEMENTATION.


  METHOD constructor.

    super->constructor( i_marca = i_marca ).

  ENDMETHOD.


  METHOD pedalear.
    IF horas_uso > 1.
    rv_accion = abap_true.
    ELSE.
    rv_accion = abap_false.
    ENDIF.

  ENDMETHOD.
ENDCLASS.
