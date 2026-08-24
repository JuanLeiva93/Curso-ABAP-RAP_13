CLASS zcl_notificacion_sms_13 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .


  PUBLIC SECTION.
  METHODS constructor importing i_num_cliente TYPE string.
        INTERFACES zif_notificable_13.

  PROTECTED SECTION.
  PRIVATE SECTION.
  DATA: num_cliente TYPE string.
ENDCLASS.



CLASS ZCL_NOTIFICACION_SMS_13 IMPLEMENTATION.


METHOD zif_notificable_13~notificar.

ENDMETHOD.


METHOD zif_notificable_13~consultar_coste_envio.
     rv_coste = '0.10'.
ENDMETHOD.


  METHOD constructor.
        num_cliente = i_num_cliente.
  ENDMETHOD.
ENDCLASS.
