CLASS zvuelos_13 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZVUELOS_13 IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

*1️⃣ Selecciona todos los campos y todos los registros de la
*tabla /DMO/FLIGHT. Muéstralos por pantalla.

**SELECT * FROM /DMO/FLIGHT INTO TABLE @DATA(lt_vuelos_13).
**out->write( lt_vuelos_13 ).

*2️⃣ Selecciona solo los campos CARRIER_ID, CONNECTION_ID y
*PRICE de todos los vuelos.

**SELECT
**CARRIER_ID,
**CONNECTION_ID,
**PRICE
**FROM /dmo/flight INTO TABLE @data(lt_vuelos_13).
**out->write( lt_vuelos_13 ).

*3️⃣ Selecciona todos los vuelos de la compañía (CARRIER_ID)
*'LH'. Muestra CARRIER_ID, CONNECTION_ID, FLIGHT_DATE y PRICE.

*SELECT FROM /DMO/FLIGHT
*FIELDS CARRIER_ID,
*        CONNECTION_ID,
*        FLIGHT_DATE,
*        PRICE
*WHERE CARRIER_ID = 'LH'
*INTO TABLE @DATA(lt_vuelos_13).
*
*IF sy-subrc = 0.
*out->write(  lt_vuelos_13  ).
*out->write( 'Datos incorrectos' ).
*ENDIF.


*4️⃣ Selecciona los vuelos cuyo precio (PRICE) sea superior
*a 5000. Muestra CARRIER_ID, CONNECTION_ID y PRICE.

*SELECT FROM /DMO/FLIGHT
*FIELDS CARRIER_ID,
*        CONNECTION_ID,
*        PRICE
*WHERE PRICE > '5000'
*INTO TABLE @DATA(lt_vuelos_13).
*
*IF sy-subrc = 0.
*out->write(  lt_vuelos_13  ).
*out->write( 'Datos incorrectos' ).
*ENDIF.

*5️⃣ Selecciona los vuelos que usen el avión (PLANE_TYPE_ID)
*'A380-800'. Muestra CARRIER_ID, CONNECTION_ID, PLANE_TYPE_ID
*y SEATS_MAX.

*SELECT FROM /DMO/FLIGHT
*FIELDS CARRIER_ID,
*        CONNECTION_ID,
*        PLANE_TYPE_ID,
*        SEATS_MAX
*WHERE PLANE_TYPE_ID = 'A380-800'
*INTO TABLE @DATA(lt_vuelos_13).
*
*IF sy-subrc = 0.
*out->write(  lt_vuelos_13  ).
*ELSE.
*out->write( 'Datos incorrectos' ).
*ENDIF.

*6️⃣ Selecciona los vuelos de la compañía 'AA' cuyo precio
*sea inferior a 1000. Muestra todos los campos.

*SELECT * FROM /DMO/FLIGHT
*WHERE CARRIER_ID = 'AA' AND PRICE < 1000
*INTO TABLE @DATA(lt_vuelos_13).
*
*IF sy-subrc = 0.
*out->write(  lt_vuelos_13  ).
*ELSE.
*out->write( 'Datos incorrectos' ).
*ENDIF.

*7️⃣ Selecciona los vuelos cuyo número de asientos ocupados
*(SEATS_OCCUPIED) sea superior al 90% de SEATS_MAX (pista:
*puedes comparar SEATS_OCCUPIED > SEATS_MAX * '0.9'). Muestra
*CARRIER_ID, CONNECTION_ID, SEATS_MAX y SEATS_OCCUPIED.

*SELECT FROM /DMO/FLIGHT
*FIELDS CARRIER_ID,
*       CONNECTION_ID,
*       SEATS_MAX,
*       SEATS_OCCUPIED
*WHERE seats_occupied > ( seats_max * division( 9, 10, 2 ) )
*INTO TABLE @DATA(lt_vuelos_13).
*
*IF sy-subrc = 0.
*out->write(  lt_vuelos_13  ).
*ELSE.
*out->write( 'Datos incorrectos' ).
*ENDIF.

*8️⃣ Selecciona los vuelos cuya moneda (CURRENCY_CODE) sea
*'EUR' o 'USD', ordenados de mayor a menor precio (ORDER BY
*PRICE DESCENDING).

*SELECT FROM /DMO/FLIGHT
*FIELDS CURRENCY_CODE,
*       PRICE
*WHERE CURRENCY_CODE = 'EUR' OR CURRENCY_CODE = 'USD'
*ORDER BY PRICE DESCENDING
*INTO TABLE @DATA(lt_vuelos_13).
*
*
*IF sy-subrc = 0.
*out->write(  lt_vuelos_13  ).
*ELSE.
*out->write( 'Datos incorrectos' ).
*ENDIF.

*9️⃣ Selecciona los vuelos de las compañías 'SQ', 'UA' o 'LH'
*que vuelen con el avión '767-200', ordenados por CARRIER_ID
*ascendente y luego por PRICE descendente.

*SELECT * FROM /DMO/FLIGHT
*WHERE CARRIER_ID IN ( 'SQ', 'UA', 'LH' )
*AND PLANE_TYPE_ID = '767-200'
*ORDER BY CARRIER_ID ASCENDING, PRICE DESCENDING
*INTO TABLE @DATA(lt_vuelos_13).
*
*IF sy-subrc = 0.
*out->write(  lt_vuelos_13  ).
*ELSE.
*out->write( 'Datos incorrectos' ).
*ENDIF.

*10 Selecciona los vuelos cuyo precio esté entre 2000 y 6000
*(BETWEEN), que no sean de la compañía 'AA', y que tengan más
*de 200 asientos máximos (SEATS_MAX). Muestra CARRIER_ID,
*CONNECTION_ID, FLIGHT_DATE, PRICE y SEATS_MAX, ordenados por
*PRICE ascendente.

*SELECT
*CARRIER_ID,
*CONNECTION_ID,
*FLIGHT_DATE,
*PRICE,
*SEATS_MAX
* FROM /DMO/FLIGHT
*WHERE PRICE BETWEEN 2000 AND 6000
*AND CARRIER_ID <> 'AA'
*AND SEATS_MAX > 200
*ORDER BY PRICE ASCENDING
*INTO TABLE @DATA(lt_vuelos_13).
*
*IF sy-subrc = 0.
*out->write(  lt_vuelos_13  ).
*ELSE.
*out->write( 'Datos incorrectos' ).
*ENDIF.

*****************************************************************************

SELECT SINGLE FROM /DMO/carrier
FIELDS carrier_id
WHERE name = 'American Airlines'
into @DATA(lv_carrier_13).

IF sy-subrc = 0.

SELECT FROM /dmo/flight
FIELDS *
WHERE carrier_id = @lv_carrier_13
INTO TABLE @DATA(lt_vuelos_13).
      IF sy-subrc = 0.
      out->write( lt_vuelos_13 ).
      ELSE.
      out->write( 'No existen vuelos o datos' ).
      ENDIF.
  ELSE.
  out->write( lt_vuelos_13 ).
ENDIF.


  ENDMETHOD.
ENDCLASS.
