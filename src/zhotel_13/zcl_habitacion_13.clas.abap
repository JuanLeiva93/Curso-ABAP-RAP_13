CLASS zcl_habitacion_13 DEFINITION
  PUBLIC
  CREATE PUBLIC .

  PUBLIC SECTION.
  CLASS-METHODS consultar_total_habitaciones RETURNING VALUE(rv_total) TYPE i.

  METHODS: constructor IMPORTING i_numero_hab TYPE string
                                 i_precio_noche TYPE zdecimals2,
           calcular_precio_total IMPORTING i_numero_noches TYPE i
                                 RETURNING VALUE(rv_importe) TYPE zdecimals2,
           registrar_reserva,
           consultar_veces_reservada RETURNING VALUE(rv_reservada) TYPE i.


  PROTECTED SECTION.
  DATA: numero_habitacion TYPE string,
        precio_noche      TYPE zdecimals2.
  PRIVATE SECTION.
  DATA veces_reservada TYPE i.
  CLASS-DATA total_habitaciones_creadas TYPE i.
ENDCLASS.



CLASS zcl_habitacion_13 IMPLEMENTATION.

  METHOD consultar_total_habitaciones.

    rv_total = total_habitaciones_creadas.

  ENDMETHOD.

  METHOD constructor.
    numero_habitacion = i_numero_hab.
    precio_noche = i_precio_noche.
    veces_reservada = 0.
  ENDMETHOD.

  METHOD calcular_precio_total.
    rv_importe = precio_noche * i_numero_noches.
  ENDMETHOD.

  METHOD registrar_reserva.
  veces_reservada += 1.
  ENDMETHOD.

  METHOD consultar_veces_reservada.
    rv_reservada = veces_reservada.
  ENDMETHOD.

ENDCLASS.
