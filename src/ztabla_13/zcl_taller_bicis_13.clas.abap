CLASS zcl_taller_bicis_13 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

  METHODS: registrar_reparacion IMPORTING i_cliente TYPE ztaller_bicis_13-cliente
                                          i_averia TYPE ztaller_bicis_13-averia
                                          RETURNING VALUE(rv_id) TYPE ztaller_bicis_13-id_reparacion.

  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_TALLER_BICIS_13 IMPLEMENTATION.


  METHOD registrar_reparacion.
    SELECT MAX( id_reparacion )  FROM ztaller_bicis_13
    INTO @DATA(lv_id_maximo).
        IF sy-subrc = 0.
            rv_id = lv_id_maximo + 1.
        ELSE.
            rv_id = 1.
        ENDIF.

        DATA(ls_reparacion) = value ztaller_bicis_13(
                            id_reparacion = rv_id
                            cliente = i_cliente
                            averia = i_averia
                            estado = '01'
).

INSERT ztaller_bicis_13 FROM @ls_reparacion.

  ENDMETHOD.
ENDCLASS.
