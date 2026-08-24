CLASS zcl_guitarra_13 DEFINITION INHERITING FROM zcl_instrumentos_13
  PUBLIC

  CREATE PUBLIC .

  PUBLIC SECTION.

  METHODS: constructor IMPORTING i_marca TYPE string
                                 i_num_cuerdas TYPE i,
           afinar_cuerda IMPORTING i_cuerda TYPE i
                         RETURNING VALUE(rv_afinada) TYPE abap_bool.

  PROTECTED SECTION.

  PRIVATE SECTION.

  DATA: num_cuerdas TYPE i.

ENDCLASS.



CLASS ZCL_GUITARRA_13 IMPLEMENTATION.


  METHOD constructor.

    super->constructor( i_marca = i_marca ).
    num_cuerdas = i_num_cuerdas.

  ENDMETHOD.


  METHOD afinar_cuerda.
        IF i_cuerda between 0 and 6.
            rv_afinada = abap_true.
        ELSE.
            rv_afinada = abap_false.
       ENDIF.
  ENDMETHOD.
ENDCLASS.
