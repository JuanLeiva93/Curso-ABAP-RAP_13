CLASS zcl_travel_13 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_TRAVEL_13 IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

***## 📋 Enunciado: "De cada viaje, el nombre del cliente"
**
***Contexto:* la tabla /DMO/TRAVEL guarda los viajes reservados, pero solo tiene el CUSTOMER_ID (un código numérico), no el nombre del cliente. El nombre completo está en la tabla /DMO/CUSTOMER.
**
***Objetivo:* monta una tabla de salida que combine, para cada viaje, el nombre del cliente que lo reservó.
**
***Pasos a seguir (misma estructura que el ejercicio de FLIGHT + CARRIER):*
**
**1. Define un tipo de salida ty_salida con estos campos:
**   - first_name (de /dmo/customer-first_name)
**   - last_name (de /dmo/customer-last_name)
**   - travel_id (de /dmo/travel-travel_id)
**   - begin_date (de /dmo/travel-begin_date)
**   - total_price (de /dmo/travel-total_price)
**   - currency_code (de /dmo/travel-currency_code)
**
**2. Recupera *todos* los viajes de /DMO/TRAVEL (campos: customer_id, travel_id, begin_date, total_price, currency_code) en una tabla interna lt_travel.
**
**3. Recupera *todos* los clientes de /DMO/CUSTOMER (campos: customer_id, first_name, last_name) en una tabla interna lt_customer.
**
**4. Recorre lt_travel con un LOOP, y por cada viaje busca (READ TABLE ... WITH KEY) el cliente correspondiente en lt_customer usando customer_id.
**
**5. Si lo encuentra (sy-subrc = 0), monta la fila de salida y añádela a la tabla final con APPEND.
**
**6. Muestra el resultado con out->write( ).

TYPES: BEGIN OF ty_salida_13,
        customer_id     TYPE /dmo/customer-customer_id,
        first_name      TYPE /dmo/customer-first_name,
        last_name       TYPE /dmo/customer-last_name,
        travel_id       TYPE /dmo/travel-travel_id,
        begin_date      TYPE /dmo/travel-begin_date,
        total_price     TYPE /dmo/travel-total_price,
        currency_code   TYPE /dmo/travel-currency_code,
       END OF ty_salida_13.

DATA: ls_salida_13 TYPE ty_salida_13,
      lt_salida_13 TYPE TABLE OF ty_salida_13.


  SELECT FROM /DMO/travel
  FIELDS *
  INTO TABLE @DATA(lt_travel_13).

  SELECT FROM /DMO/customer
  FIELDS customer_id, first_name, LAST_name
  INTO TABLE @DATA(lt_customer_13).

  LOOP AT lt_travel_13 INTO DATA(ls_travel_13).
    READ TABLE lt_customer_13 INTO DATA(ls_customer_13)
    WITH KEY customer_id = ls_travel_13-customer_id.
    IF sy-subrc = 0.
*    ls_salida_13-customer_id = ls_customer_13-customer_id.
*    ls_salida_13-first_name = ls_customer_13-first_name.
*    ls_salida_13-last_name = ls_customer_13-last_name.
*    ls_salida_13-travel_id = ls_travel_13-travel_id.
*    ls_salida_13-begin_date = ls_travel_13-begin_date.
*    ls_salida_13-total_price = ls_travel_13-total_price.
*    ls_salida_13-currency_code = ls_travel_13-currency_code.

MOVE-CORRESPONDING ls_customer_13 TO ls_salida_13.
MOVE-CORRESPONDING ls_travel_13 TO ls_salida_13.

    APPEND ls_salida_13 TO lt_salida_13.

    ENDIF.
    ENDLOOP.

  out->write( | El total de líneas es de: { lines( lt_salida_13 ) } | ).
  out->write( lt_salida_13 ).


  ENDMETHOD.
ENDCLASS.
