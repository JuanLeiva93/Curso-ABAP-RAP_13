CLASS zcl_taqueria_13 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_TAQUERIA_13 IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

* Bloque 0
* == Declaración de variables ==

  DATA lt_taqueria TYPE TABLE OF ztaquerias_13.
  DATA ls_taqueria TYPE ztaquerias_13.

* Bloque 1
* == CREATE. Insertando taquerias ==
 out->write( 'Bloque 1 y 2' ).
  ls_taqueria-id_taqueria = '456789'.
  ls_taqueria-nombre = 'Taquitobro'.
  ls_taqueria-estado = 'CM'.
  ls_taqueria-especialidad = 'PA'.
  ls_taqueria-nivel_picante = '1'.
  ls_taqueria-precio_taco = '1320.50'.

  INSERT ztaquerias_13 FROM @ls_taqueria.

* Bloque 2
* == CREATE (ERROR): Clave duplicada ==

  IF sy-subrc = 0.
        out->write( 'Taquería insertada correctamente' ).
  ELSE.
        out->write( 'El ID está duplicado // Ya existe una taqueria con ese ID' ).
  ENDIF.

* Bloque 3
* == READ: Leer una taqueria por su ID ==
 out->write( 'Bloque 3' ).
DATA zid_taq TYPE ztaquerias_13.

SELECT SINGLE *
  FROM ztaquerias_13
  WHERE id_taqueria = '345678'
  INTO @ls_taqueria.

    IF sy-subrc = 0.
        out->write( | La taquería con ID { ls_taqueria-id_taqueria } es { ls_taqueria-nombre } en el estado de { ls_taqueria-estado } y su precio es de { ls_taqueria-precio_taco }| ).
  ELSE.
        out->write( 'No existe ninguna taqueria asociada a ese ID' ).
  ENDIF.

* Bloque 4
* == READ (ERROR): Taqueria inexistente ==
 out->write( 'Bloque 4' ).

DATA zid2_taq TYPE ztaquerias_13.

SELECT SINGLE *
  FROM ztaquerias_13
  WHERE id_taqueria = '123123'
  INTO @ls_taqueria.

    IF sy-subrc = 0.
        out->write( | La taquería con ID { ls_taqueria-id_taqueria } es { ls_taqueria-nombre } en el estado de { ls_taqueria-estado } y su precio es de { ls_taqueria-precio_taco }| ).
  ELSE.
        out->write( 'No existe ninguna taqueria asociada a ese ID' ).
  ENDIF.


* Bloque 5
* == READ: Listar taquerias por estado ==
 out->write( 'Bloque 5' ).

DATA zestado_taq2 TYPE ztaquerias_13.

SELECT *
  FROM ztaquerias_13
  WHERE estado = 'CM'
  INTO TABLE @lt_taqueria.

IF sy-subrc = 0.
  out->write( |Se han encontrado { lines( lt_taqueria ) } taquerias| ).
ELSE.
  out->write( 'No hay taquerias en ese estado' ).
ENDIF.

* Bloque 6
* == UPDATE: Actualizar precio ==
 out->write( 'Bloque 6' ).

DATA zprecio_taq TYPE ztaquerias_13.

ls_taqueria-precio_taco        = '1500.00'.   " precio actualizado

UPDATE ztaquerias_13 FROM @ls_taqueria.

IF sy-subrc = 0.
  out->write( | Precio del taco actualizado para la taquería { ls_taqueria-nombre } | ).
ELSE.
  out->write( 'Error: el registro no existe, no se puede actualizar' ).
ENDIF.

* Bloque 7
* == UPDATE (ERROR): Taqueria inexistente ==
 out->write( 'Bloque 7' ).

DATA zid3_taq TYPE ztaquerias_13.

ls_taqueria-id_taqueria        = '123123'.

UPDATE ztaquerias_13 FROM @ls_taqueria.

IF sy-subrc = 0.
  out->write( | ID actualizado para la taquería { ls_taqueria-nombre } | ).
ELSE.
  out->write( 'Error: el registro no existe, no se puede actualizar el ID' ).
ENDIF.

* Bloque 8
* == DELETE: Borrar taqueria ==
 out->write( 'Bloque 8' ).

DATA zdelete_id TYPE ztaquerias_13.

ls_taqueria-id_taqueria = '123456'.

DELETE ztaquerias_13 FROM @ls_taqueria.

IF sy-subrc = 0.
  out->write( 'Taquería  borrado' ).
ELSE.
  out->write( 'No se ha encontrado la taquería a borrar' ).
ENDIF.

*Bloque 9
* == READ final: Recuento ==
 out->write( 'Bloque 9' ).

SELECT COUNT(*) FROM ztaquerias_13 INTO @data(lv_num_taq).

    IF sy-subrc = 0.
        out->write( | Las taquerías restantes son un total de: { lv_num_taq } | ).
  ELSE.
        out->write( 'Error 404' ).
  ENDIF.

  ENDMETHOD.
ENDCLASS.
