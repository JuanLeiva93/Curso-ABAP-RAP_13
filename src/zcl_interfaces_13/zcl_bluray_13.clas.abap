CLASS zcl_bluray_13 DEFINITION
  PUBLIC
  INHERITING FROM zcl_recomendable_13
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES zif_recomendable_13 .

    METHODS: constructor IMPORTING i_titulo TYPE string
                                   i_precio_alquiler TYPE zdecimals2
                                   i_version_4k TYPE abap_bool,
             calcular_precio_final REDEFINITION.

  PROTECTED SECTION.
  PRIVATE SECTION.

  DATA: version_4k TYPE abap_bool.

ENDCLASS.



CLASS ZCL_BLURAY_13 IMPLEMENTATION.


  METHOD constructor.

    super->constructor( i_titulo = i_titulo i_precio_alquiler = i_precio_alquiler ).
           version_4k = i_version_4k.

  ENDMETHOD.


  METHOD calcular_precio_final.

super->calcular_precio_final(  ).
        If version_4k = abap_true.
           rv_precio *= '1.50'.
        ENDIF.

  ENDMETHOD.


  METHOD zif_recomendable_13~recomendar.

  ENDMETHOD.
ENDCLASS.
