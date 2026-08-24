CLASS zcl_cafetera_13 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

METHODS: constructor IMPORTING c_agua TYPE i,
         preparar_cafe,
         consultar_agua RETURNING VALUE(restante) TYPE i.

  PROTECTED SECTION.
  PRIVATE SECTION.

   DATA: cantidad_agua TYPE i.

ENDCLASS.



CLASS ZCL_CAFETERA_13 IMPLEMENTATION.


METHOD: constructor.
    cantidad_agua = c_agua.
  ENDMETHOD.


  METHOD: preparar_cafe.
      IF cantidad_agua >= 250.
    cantidad_agua = cantidad_agua - 250.
ENDIF.
  ENDMETHOD.


METHOD consultar_agua.
    restante = cantidad_agua.
   ENDMETHOD.
ENDCLASS.
