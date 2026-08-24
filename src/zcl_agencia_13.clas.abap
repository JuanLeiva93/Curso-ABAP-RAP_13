CLASS zcl_agencia_13 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_AGENCIA_13 IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

SELECT * FROM /DMO/TRAVEL INTO TABLE @DATA(lt_travel_13).
out->write( lt_travel_13 ).

*IF sy-subrc = 0.
*
*SELECT SINGLE
*FIELD travel_id
*FROM /DMO/TRAVEL
*INTO TABLE @DATA(lt_travel_13).
*out->write( lt_travel_13 ).
*
*ELSE.
*out->write( 'No se encontraron datos' ).
*ENDIF.



**SELECT * FROM /DMO/FLIGHT INTO TABLE @DATA(lt_vuelos_13).
**out->write( lt_vuelos_13 ).


  ENDMETHOD.
ENDCLASS.
