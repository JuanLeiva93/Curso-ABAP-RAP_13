CLASS zcl_tabla_alumno_13 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_TABLA_ALUMNO_13 IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

  DATA lt_alumno TYPE TABLE OF ztabla_alum_13.
  DATA ls_alumno TYPE ztabla_alum_13.

  ls_alumno-id_curso = 'CURSO2'.
  ls_alumno-dni = '12345678b'.
  ls_alumno-nombre = 'Juan Leiva'.
  ls_alumno-edad = '33'.
  ls_alumno-nivel = 'IN'.

  INSERT ztabla_alum_13 FROM @ls_alumno.

  IF sy-subrc = 0.
        out->write( 'Alumno insertado correctamente' ).
  ELSE.
        out->write( 'Fallo al insertar los datos' ).
  ENDIF.
  COMMIT WORK.



  ENDMETHOD.
ENDCLASS.
