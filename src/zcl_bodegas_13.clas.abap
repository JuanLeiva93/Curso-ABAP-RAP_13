CLASS zcl_bodegas_13 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_BODEGAS_13 IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

* Bloque 0
* == Declaración de variables ==

  DATA lt_bodega TYPE TABLE OF zbodegas_13.
  DATA ls_bodega TYPE zbodegas_13.

* Bloque 0.5
* == Limpieza previa: borrar registros de pruebas anteriores ==

DELETE FROM zbodegas_13
  WHERE id_bodega IN ( 'BOD001', 'BOD002', 'BOD003' ).

out->write( 'Datos anteriores eliminados, listo para reinsertar' ).
* Bloque 1
* == CREATE. Insertando bodegas ==

 out->write( 'Bloque 1 y 2' ).

 INSERT zbodegas_13 FROM TABLE @( VALUE #(
 (
  id_bodega = 'BOD001'
  nombre = 'Marqués de Rioja'
  denominacion = 'RI'
  tipo_vino = 'TI'
  anyo_fundacion = '1902'
  precio_botella = '12.50' )

(
  id_bodega = 'BOD002'
  nombre = 'Pazo Do Mar'
  denominacion = 'RS'
  tipo_vino = 'BL'
  anyo_fundacion = '1978'
  precio_botella = '9.90' )

(
  id_bodega = 'BOD003'
  nombre = 'Finca Priorat Alta'
  denominacion = 'PR'
  tipo_vino = 'TI'
  anyo_fundacion = '1995'
  precio_botella = '22.00' )
) ).

* Bloque 2
* == CREATE (ERROR): Clave duplicada ==

  IF sy-subrc = 0.
        out->write( 'Bodega insertada correctamente' ).
  ELSE.
        out->write( 'El ID está duplicado // Ya existe una bodega con ese ID' ).
  ENDIF.

* Bloque 3
* == READ: Leer una bodega por su ID ==
 out->write( 'Bloque 3' ).

DATA zid_bod TYPE zbodegas_13.

SELECT SINGLE *
  FROM zbodegas_13
  WHERE id_bodega = 'BOD001'
  INTO @ls_bodega.

    IF sy-subrc = 0.
        out->write( | La bodega con ID { ls_bodega-id_bodega } es { ls_bodega-nombre } con la denominacion { ls_bodega-denominacion } | ).
        out->write( | fundada en el año { ls_bodega-anyo_fundacion } y con el tipo de vino { ls_bodega-tipo_vino } con un precio de: { ls_bodega-precio_botella } | ).
  ELSE.
        out->write( 'No existe ninguna bodega asociada a ese ID' ).
  ENDIF.

* Bloque 4
* == READ (ERROR): bodega inexistente ==
 out->write( 'Bloque 4' ).

DATA zid2_bod TYPE zbodegas_13.

SELECT SINGLE *
  FROM zbodegas_13
  WHERE id_bodega = '123123'
  INTO @ls_bodega.

    IF sy-subrc = 0.
        out->write( | La bodega con ID { ls_bodega-id_bodega } es { ls_bodega-nombre } | ).
  ELSE.
        out->write( 'No existe ninguna bodega asociada a ese ID' ).
  ENDIF.


* Bloque 5
* == READ: Listar taquerias por estado ==
 out->write( 'Bloque 5' ).

DATA zdenominacion_bod TYPE zbodegas_13.

SELECT *
  FROM zbodegas_13
  WHERE denominacion = 'RI'
  INTO TABLE @lt_bodega.

IF sy-subrc = 0.
  out->write( |Se han encontrado { lines( lt_bodega ) } bodegas| ).
ELSE.
  out->write( 'No hay bodegas con esa denominación' ).
ENDIF.

* Bloque 6
* == UPDATE: Actualizar precio botella ==
 out->write( 'Bloque 6' ).

DATA zprecio_botella TYPE zbodegas_13.

ls_bodega-nombre = 'Pazo Do Mar'.
ls_bodega-precio_botella       = '11.00'.   " precio actualizado

UPDATE zbodegas_13 FROM @ls_bodega.

IF sy-subrc = 0.
  out->write( | Precio de la botella actualizado para la bodega { ls_bodega-nombre } ahora cuesta { ls_bodega-precio_botella } | ).
ELSE.
  out->write( 'Error: el registro no existe, no se puede actualizar' ).
ENDIF.

* Bloque 7
* == UPDATE (ERROR): bodega inexistente ==
 out->write( 'Bloque 7' ).

DATA zid3_bodega TYPE zbodegas_13.

ls_bodega-id_bodega        = '123123'.

UPDATE zbodegas_13 FROM @ls_bodega.

IF sy-subrc = 0.
  out->write( | ID actualizado para la bodega { ls_bodega-nombre } | ).
ELSE.
  out->write( 'Error: el registro no existe, no se puede actualizar el ID' ).
ENDIF.

* Bloque 8
* == DELETE: Borrar bodega ==
 out->write( 'Bloque 8' ).

DATA zdelete_id TYPE zbodegas_13.

ls_bodega-id_bodega = 'BOD003'.

DELETE zbodegas_13 FROM @ls_bodega.

IF sy-subrc = 0.
  out->write( 'Bodega  eliminada correctamente' ).
ELSE.
  out->write( 'No se ha encontrado la bodega a borrar' ).
ENDIF.

*Bloque 9
* == READ final: Recuento ==
 out->write( 'Bloque 9' ).

SELECT COUNT(*) FROM zbodegas_13 INTO @data(lv_num_bod).

    IF sy-subrc = 0.
        out->write( | Las bodegas restantes son un total de: { lv_num_bod } | ).
  ELSE.
        out->write( 'Error 404' ).
  ENDIF.


  ENDMETHOD.
ENDCLASS.
