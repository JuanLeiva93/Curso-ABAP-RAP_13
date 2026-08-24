CLASS zcl_ejercicios_clase2_13 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_EJERCICIOS_CLASE2_13 IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

**## 📋 Ejercicio 1 — Dificultad baja
**
***"¿Quién gestionó cada viaje?"*
**
**Muestra, para cada viaje registrado, el nombre de la agencia que lo gestionó junto con el travel_id, begin_date y overall_status.

SELECT FROM /dmo/agency AS a
        INNER JOIN /dmo/travel AS t
            ON a~agency_id = t~agency_id
        INNER JOIN  /dmo/trvl_stat_t as ts
        ON t~status = ts~travel_status
    FIELDS a~name,
           t~travel_id,
           t~begin_date,
           t~status,
           ts~text as overall_status

    INTO TABLE @DATA(lt_agency_13).

    IF sy-subrc = 0.
      out->write( | Se han encontrado un total de: { lines( lt_agency_13 ) } líneas | ).
      out->write( lt_agency_13 ).
    ELSE.
      out->write( 'No se han obtenido datos' ).
    ENDIF.

**## 📋 Ejercicio 2 — Dificultad media
**
***"Ruta completa de cada vuelo"*
**
**Muestra, para cada vuelo, el nombre y ciudad del aeropuerto de origen y el nombre y ciudad del aeropuerto de destino, junto con el connection_id, flight_date y price.

*SELECT FROM /dmo/airport AS a
*        INNER JOIN /dmo/travel AS t
*            ON a~agency_id = t~agency_id
*    FIELDS a~name,
*           t~travel_id,
*           t~begin_date,
*           t~status as overall_status
*
*    INTO TABLE @DATA(lt_agency_13).
*
*    IF sy-subrc = 0.
*      out->write( | Se han encontrado un total de: { lines( lt_agency_13 ) } líneas | ).
*      out->write( lt_agency_13 ).
*    ELSE.
*      out->write( 'No se han obtenido datos' ).
*    ENDIF.

**## 📋 Ejercicio 3 — Dificultad alta
**
***"El extra que pidió cada cliente"*
**
**Muestra, para cada suplemento reservado (booking supplement), el nombre y apellido del cliente que lo pidió, el nombre de la categoría/tipo de suplemento, su precio, y el travel_id y booking_id correspondientes.

  ENDMETHOD.
ENDCLASS.
