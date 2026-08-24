CLASS zcl_test_dron_13 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_TEST_DRON_13 IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

  DATA(lo_dron) = NEW zcl_dron_13( i_carga_max = 5 ).

  lo_dron->recoger_paquete( i_carga = 3 ).
    out->write( 'Sa recogio er paquete' ).
  lo_dron->consultar_bateria(  ).
  lo_dron->volar_a_cliente(  ).
    out->write( 'Sa entregao er paquete, vorvemo a por otro' ).
   lo_dron->consultar_bateria(  ).
  lo_dron->recoger_paquete( i_carga = 2 ).
    out->write( 'Sa recogio er segundo paquete. No es tan pesao como er anterió' ).
  lo_dron->consultar_bateria(  ).
  lo_dron->volar_a_cliente( ).
    out->write( 'noh vamoh' ).
  lo_dron->consultar_bateria(  ).
  lo_dron->volar_a_cliente( ).
    out->write( 'vorvemo a volá, que cansao shiquillo' ).
  lo_dron->consultar_bateria(  ).
  lo_dron->volar_a_cliente( ).
    out->write( 'illo, yas toy cansao' ).
  lo_dron->consultar_bateria(  ).
  lo_dron->recoger_paquete( i_carga = 2 ).
    out->write( 'no pueo pisha, no teno fuersa' ).
  lo_dron->consultar_bateria(  ).  lo_dron->consultar_bateria(  ).
  lo_dron->recargar( i_recarga = 100 ).
    out->write( 'amonoo, er descansito, que weno ioooo' ).
  lo_dron->consultar_bateria(  )..
  lo_dron->recoger_paquete( i_carga = 2 ).
    out->write( 'aora ji, tamo ready mi rey, hemo cogio er paquete' ).
  lo_dron->consultar_bateria(  ).




  ENDMETHOD.
ENDCLASS.
