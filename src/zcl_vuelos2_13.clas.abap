CLASS zcl_vuelos2_13 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_VUELOS2_13 IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

TYPES: BEGIN OF ty_salida_13,
        name TYPE /DMO/CARRIER-name,
        connection_id TYPE /DMO/flight-connection_id,
        flight_date TYPE /DMO/flight-flight_date,
        price TYPE /DMO/flight-price,
        currency_code TYPE /DMO/flight-currency_code,
       END OF ty_salida_13.

DATA: ls_salida_13 TYPE ty_salida_13,
      lt_salida_13 TYPE TABLE OF ty_salida_13.


  SELECT FROM /DMO/flight
  FIELDS *
  INTO TABLE @DATA(lt_flight_13).

  SELECT FROM /DMO/carrier
  FIELDS carrier_id, name
  INTO TABLE @DATA(lt_carrier_13).

  LOOP AT lt_flight_13 INTO DATA(ls_flight_13).
    READ TABLE lt_carrier_13 INTO DATA(ls_carrier_13)
    WITH KEY carrier_id = ls_flight_13-carrier_id.
    IF sy-subrc = 0.
    ls_salida_13-name = ls_carrier_13-name.
    ls_salida_13-connection_id = ls_flight_13-connection_id.
    ls_salida_13-flight_date = ls_flight_13-flight_date.
    ls_salida_13-price = ls_flight_13-price.
    ls_salida_13-currency_code = ls_flight_13-currency_code.
    APPEND ls_salida_13 TO lt_salida_13.

    ENDIF.
    ENDLOOP.

  out->write( lt_salida_13 ).





  ENDMETHOD.
ENDCLASS.
