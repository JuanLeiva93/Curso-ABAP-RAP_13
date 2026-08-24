CLASS zcl_ejercicios_clase_13 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_EJERCICIOS_CLASE_13 IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

***  ## 📋 Ejercicio 1 — Guiado (como el anterior)
***
****"Vuelos con su avión y su aerolínea"*
***
***Con un único SELECT ... INNER JOIN entre /dmo/flight (alias f) y /dmo/carrier (alias c),
*muestra: nombre de la aerolínea, connection_id, flight_date, price, currency_code y plane_type_id.
*Empareja las tablas por carrier_id. Guarda el resultado en una tabla interna, comprueba sy-subrc y muéstralo con out->write( ).
***
***Reto extra: añade WHERE f~price > 5000 y ORDER BY f~price DESCENDING.

*SELECT FROM /dmo/flight AS f
*INNER JOIN /dmo/carrier AS c
*ON f~carrier_id = c~carrier_id
*FIELDS c~name,
*       f~connection_id,
*       f~flight_date,
*       f~price,
*       f~currency_code,
*       f~plane_type_id
*WHERE f~price > 5000
*ORDER BY f~price DESCENDING
*INTO TABLE @DATA(lt_flight_13).
*
*IF sy-subrc = 0.
*    out->write( lt_flight_13 ).
*    ELSE.
*    out->write( 'No se han obtenido datos' ).
*ENDIF.




***## 📋 Ejercicio 2 — Semi-abierto
***
****"¿Quién reservó cada vuelo?"*
***
***Tienes las tablas /DMO/BOOKING y /DMO/CUSTOMER.
*Muestra, para cada reserva, el nombre y apellido del cliente junto con el travel_id, booking_id y booking_date.
***
***Tú decides: qué alias usar, qué campo es la clave de unión entre ambas tablas
*(pista: no es travel_id), y si necesitas algún WHERE para que el resultado tenga sentido.

*SELECT FROM /dmo/booking AS b
*INNER JOIN /dmo/customer AS c
*ON c~customer_id = b~customer_id
*FIELDS c~first_name,
*       c~last_name,
*       b~travel_id,
*       b~booking_id,
*       b~booking_date
*INTO TABLE @DATA(lt_booking_13).
*
*IF sy-subrc = 0.
*    out->write( | Se han encontrado un total de: { lines( lt_booking_13 ) } líneas | ).
*    out->write( lt_booking_13 ).
*    ELSE.
*    out->write( 'No se han obtenido datos' ).
*ENDIF.

***## 📋 Ejercicio 3 — Abierto
***
****"El itinerario completo de una reserva"*
***
***Un BOOKING no te dice directamente qué avión ni qué aerolínea vuela — solo tiene claves.
*Usando las tablas que hemos visto hoy (/DMO/BOOKING, /DMO/FLIGHT, /DMO/CARRIER), construye un SELECT con *dos JOIN encadenados* que muestre, para cada reserva:
*nombre de la aerolínea, connection_id, flight_date, plane_type_id y booking_id.
***
***No te doy los ON: tienes que averiguar tú qué campos conectan cada par de tablas mirando sus claves en Data Preview o en la definición de la tabla (pestaña Foreign Keys).

*    SELECT FROM /dmo/booking AS b
*        INNER JOIN /dmo/flight AS f
*            ON b~carrier_id = f~carrier_id
*                and b~connection_id = f~connection_id
*                and b~flight_date = f~flight_date
*        INNER JOIN /dmo/carrier AS c
*            ON c~carrier_id = b~carrier_id
*    FIELDS c~name,
*           f~connection_id,
*           b~flight_date,
*           f~plane_type_id,
*           b~booking_id
*
*    INTO TABLE @DATA(lt_booking_13).
*
*    IF sy-subrc = 0.
*      out->write( | Se han encontrado un total de: { lines( lt_booking_13 ) } líneas | ).
*      out->write( lt_booking_13 ).
*    ELSE.
*      out->write( 'No se han obtenido datos' ).
*    ENDIF.


*Partiendo de ID de reserva y del ID de aerolinea
*Dime que agencia de viaje vendió esa reserva
*Tablas implicadas, /dmo/agency /dmo/booking /dmo/travel

SELECT FROM /dmo/booking AS b
        INNER JOIN /dmo/travel AS t
            ON b~travel_id = t~travel_id
        INNER JOIN /dmo/agency AS a
            ON t~agency_id = a~agency_id
    FIELDS a~name,
           b~carrier_id,
           a~agency_id,
           b~booking_id,
           b~booking_date,
           b~connection_id,
           t~customer_id

    WHERE b~customer_id = '000555' AND b~connection_id = '0322'
    ORDER BY t~customer_id DESCENDING
    INTO TABLE @DATA(lt_reserva_13).

    IF sy-subrc = 0.
      out->write( | Se han encontrado un total de: { lines( lt_reserva_13 ) } líneas | ).
      out->write( lt_reserva_13 ).
    ELSE.
      out->write( 'No se han obtenido datos' ).
    ENDIF.
  ENDMETHOD.
ENDCLASS.
