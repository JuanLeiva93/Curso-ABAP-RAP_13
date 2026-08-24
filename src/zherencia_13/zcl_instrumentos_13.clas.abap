CLASS zcl_instrumentos_13 DEFINITION
  PUBLIC
*  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

  METHODS: constructor IMPORTING i_marca TYPE string,
           registrar_practica IMPORTING horas_practicas TYPE i,
           consultar_horas_uso RETURNING VALUE(rv_horas) TYPE i.
  PROTECTED SECTION.

  DATA: marca TYPE string,
        horas_uso TYPE i.

  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_INSTRUMENTOS_13 IMPLEMENTATION.


  METHOD constructor.
        marca = i_marca.
  ENDMETHOD.


  METHOD registrar_practica.
        horas_uso += horas_practicas.
  ENDMETHOD.


  METHOD consultar_horas_uso.
      rv_horas = horas_uso.
  ENDMETHOD.
ENDCLASS.
