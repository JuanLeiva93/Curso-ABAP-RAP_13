CLASS zcl_primera_clase_13 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_PRIMERA_CLASE_13 IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

  TYPES: BEGIN OF ty_pedido,
            id_pedido       TYPE i,
            importe         TYPE p LENGTH 10 DECIMALS 2,
            tipo_cliente    TYPE string,
        END OF ty_pedido.

DATA ls_pedido      TYPE ty_pedido.
DATA lt_pedido      TYPE TABLE OF ty_pedido.
DATA lv_contador    TYPE i.
DATA lv_resto       TYPE i.

DO  6 TIMES.
    lv_contador += 1.
    ls_pedido-id_pedido = lv_contador.

    ls_pedido-importe = lv_contador * '120.75'.
    lv_resto = lv_contador MOD 2.
        CASE lv_resto.
            WHEN 0.
                ls_pedido-tipo_cliente = 'PREMIUM'.
            WHEN 1.
                ls_pedido-tipo_cliente = 'ESTANDAR'.
        ENDCASE.
    APPEND ls_pedido TO lt_pedido.
ENDDO.

out->write( lt_pedido ).


ENDMETHOD.
ENDCLASS.
