CLASS zcl_recomendable_13 DEFINITION
  PUBLIC
  CREATE PUBLIC .

  PUBLIC SECTION.

  METHODS: constructor IMPORTING i_titulo TYPE string
                                i_precio_alquiler TYPE zdecimals2,
          calcular_precio_final RETURNING VALUE(rv_precio) TYPE i,
          registrar_alquiler,
          consultar_veces_alquilado RETURNING VALUE(rv_veces) TYPE i .
  PROTECTED SECTION.

    DATA: titulo TYPE string,
        precio_alquiler TYPE zdecimals2.

  PRIVATE SECTION.

DATA: veces_alquilado TYPE i.

ENDCLASS.



CLASS ZCL_RECOMENDABLE_13 IMPLEMENTATION.


  METHOD constructor.
    titulo = i_titulo.
    precio_alquiler = i_precio_alquiler.
    veces_alquilado = 0.
  ENDMETHOD.


  METHOD calcular_precio_final.
    rv_precio = precio_alquiler.
  ENDMETHOD.


  METHOD registrar_alquiler.
    veces_alquilado += 1.
  ENDMETHOD.


  METHOD consultar_veces_alquilado.
    return veces_alquilado.
  ENDMETHOD.
ENDCLASS.
