CLASS zcl_test_notificable_13 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_TEST_NOTIFICABLE_13 IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

  DATA(lo_sms) = NEW zcl_notificacion_sms_13( i_num_cliente = 'numelo8' ).
  DATA(lo_carta) = NEW zcl_notificacion_carta_13( i_dir_postal = 'desengaño 21' ).

  lo_sms->zif_notificable_13~notificar( i_mensaje = 'Notificación SMS' ).
  lo_carta->zif_notificable_13~notificar( i_mensaje = 'Notificación Carta' ).

  DATA(lv_coste) = lo_sms->zif_notificable_13~consultar_coste_envio(  ).
    out->write( | El coste de enviar el sms es de: { lv_coste }€ | ).

  lv_coste = lo_carta->zif_notificable_13~consultar_coste_envio(  ).
    out->write( | El coste de enviar la carta es de: { lv_coste }€ | ).

 DATA: lt_notificaciones TYPE TABLE OF REF TO zif_notificable_13.
 APPEND lo_sms to lt_notificaciones.
 APPEND lo_carta to lt_notificaciones.

 APPEND NEW zcl_notificacion_sms_13( i_num_cliente = '633113030' ) TO lt_notificaciones.
 APPEND NEW zcl_notificacion_sms_13( i_num_cliente = '722112233' ) TO lt_notificaciones.
 APPEND NEW zcl_notificacion_carta_13( i_dir_postal = 'Calle 123' ) TO lt_notificaciones.
 APPEND NEW zcl_notificacion_carta_13( i_dir_postal = '13 Rue del Percebe' ) TO lt_notificaciones.

 out->write( | Comienza el bucle:| ).
 DATA(lv_contador) = 0.
 LOOP AT lt_notificaciones INTO data(lo_notificacion).
    lv_coste = lo_notificacion->consultar_coste_envio(  ).
    out->write( |El coste es de: { lv_coste }€ | ).
    lv_contador += 1.

    DATA(lo_descriptor) =
    cl_abap_typedescr=>describe_by_object_ref( lo_notificacion ).
    DATA(lv_tipo_real) = lo_descriptor->get_relative_name(  ).
    out->write( |La notificación es de tipo: { lv_tipo_real }| ).

    ENDLOOP.

  ENDMETHOD.
ENDCLASS.
