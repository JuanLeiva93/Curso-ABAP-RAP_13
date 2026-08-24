CLASS zcl_dron_13 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

  METHODS: constructor IMPORTING i_carga_max TYPE i,

           recoger_paquete IMPORTING i_carga TYPE i
                           RETURNING VALUE(rv_accion) TYPE abap_bool,
           volar_a_cliente RETURNING VALUE(rv_vuelo) TYPE abap_bool,
           recargar IMPORTING i_recarga TYPE i,
           consultar_bateria EXPORTING e_bateria TYPE i
                                       e_carga TYPE i
                                       e_modo_reserva TYPE abap_bool.

  PROTECTED SECTION.
  PRIVATE SECTION.

  DATA: bateria TYPE i,
        carga TYPE i,
        carga_max TYPE i,
        modo_reserva TYPE abap_bool.
ENDCLASS.



CLASS ZCL_DRON_13 IMPLEMENTATION.


  METHOD constructor.
        carga_max = i_carga_max.
        bateria = 100.
        modo_reserva = abap_false.
  ENDMETHOD.


  METHOD recoger_paquete.
    carga = i_carga.
    IF   i_carga <= carga_max AND bateria >= 20.
          rv_accion = abap_true.
    ELSE.
           rv_accion = abap_false.
    ENDIF.
  ENDMETHOD.


  METHOD volar_a_cliente.
        IF carga > 0 AND bateria > 20.
            bateria -= 15.
            carga = 0.
            rv_vuelo = abap_true.
        ELSEIF carga = 0 AND bateria > 20.
               bateria -= 5.
            rv_vuelo = abap_true.
        ELSE.
            rv_vuelo = abap_false.
        ENDIF.

        IF bateria <= 10.
               modo_reserva = abap_true.
               rv_vuelo = abap_false.
        ENDIF.
  ENDMETHOD.


  METHOD recargar.
        bateria = i_recarga.
        bateria = 100.
  ENDMETHOD.


  METHOD consultar_bateria.
        bateria = e_bateria.
        carga = e_carga.
        modo_reserva = e_modo_reserva.

  ENDMETHOD.
ENDCLASS.
