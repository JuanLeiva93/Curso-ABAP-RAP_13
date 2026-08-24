CLASS zcl_bombilla_13 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    METHODS: constructor IMPORTING i_potencia TYPE i,
             encender,
            get_encendida RETURNING VALUE(estado) TYPE abap_bool.

  PROTECTED SECTION.
  PRIVATE SECTION.

     DATA: esta_encendida TYPE abap_bool,
           potencia TYPE i.



ENDCLASS.



CLASS ZCL_BOMBILLA_13 IMPLEMENTATION.


  METHOD: constructor.
    potencia = i_potencia.
  ENDMETHOD.


  METHOD: encender.
    esta_encendida = abap_true.
  ENDMETHOD.


  METHOD get_encendida.
    estado = esta_encendida.
   ENDMETHOD.
ENDCLASS.
