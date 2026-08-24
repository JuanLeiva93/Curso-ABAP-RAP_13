CLASS zcl_extintor_13 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

  METHODS: constructor IMPORTING c_carga TYPE i,
  usar,
  consultar_carga RETURNING VALUE(restante) TYPE i.

  PROTECTED SECTION.
  PRIVATE SECTION.

  DATA: cantidad_carga TYPE i.

ENDCLASS.



CLASS ZCL_EXTINTOR_13 IMPLEMENTATION.


METHOD constructor.
    cantidad_carga = c_carga.
ENDMETHOD.


METHOD usar.
IF cantidad_carga >= 35.
cantidad_carga -= 35.
ENDIF.
ENDMETHOD.


METHOD consultar_carga.
restante = cantidad_carga.
ENDMETHOD.
ENDCLASS.
