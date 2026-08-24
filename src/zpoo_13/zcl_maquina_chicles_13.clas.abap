CLASS zcl_maquina_chicles_13 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

  METHODS: constructor importing i_chicles TYPE i,
           vender_chicle importing i_moneda TYPE i
                         RETURNING VALUE(rv_dinero) TYPE i,
           consultar_stock RETURNING VALUE(rv_stock) TYPE i.

  PROTECTED SECTION.
  PRIVATE SECTION.

  DATA: chicles TYPE i,
        precio  TYPE i.

ENDCLASS.



CLASS ZCL_MAQUINA_CHICLES_13 IMPLEMENTATION.


METHOD constructor.
chicles = i_chicles.
precio = 25.
ENDMETHOD.


METHOD vender_chicle.
    IF chicles > 0.
        IF i_moneda < 25.
            rv_dinero = i_moneda.
        ELSE.
            rv_dinero = i_moneda - precio.
            chicles -= 1.
        ENDIF.
    ELSE.
        rv_dinero = i_moneda.
    ENDIF.

ENDMETHOD.


METHOD consultar_stock.
    rv_stock = chicles.
 ENDMETHOD.
ENDCLASS.
