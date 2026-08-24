CLASS zcl_notificacion_carta_13 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

  METHODS constructor importing i_dir_postal TYPE string.
        INTERFACES zif_notificable_13.

  PROTECTED SECTION.
  PRIVATE SECTION.
  DATA: dir_postal TYPE string.
ENDCLASS.



CLASS ZCL_NOTIFICACION_CARTA_13 IMPLEMENTATION.


METHOD zif_notificable_13~notificar.

ENDMETHOD.


METHOD zif_notificable_13~consultar_coste_envio.
    rv_coste = '1.20'.
ENDMETHOD.


  METHOD constructor.
        dir_postal = i_dir_postal.
  ENDMETHOD.
ENDCLASS.
