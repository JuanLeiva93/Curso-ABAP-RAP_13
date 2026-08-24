CLASS zcl_ejercicios_casa_13 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_EJERCICIOS_CASA_13 IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

*  Ejercicio: 4 enunciados con field-symbols y declaraciones inline
*
*1. (Simple) — La tienda de videojuegos
*Declara con TYPES/DATA una estructura ty_videojuego con los campos titulo (texto) y precio (decimal),
*y su tabla lt_videojuego. Añade 4 videojuegos con APPEND. Usando LOOP AT ... ASSIGNING,
*recorre la tabla y aplica una rebaja del 20% al precio de cada videojuego directamente sobre la fila original (sin usar INTO).
* Al terminar, usando un segundo LOOP AT (esta vez con INTO o declaración inline), muestra con out->write( ) y pipes el título y el nuevo precio de cada uno.

* TYPES: BEGIN OF ty_videojuego,
*            titulo      TYPE string,
*            precio      TYPE p LENGTH 10 DECIMALS 2,
*        END OF ty_videojuego.
*
*DATA: lt_videojuego TYPE TABLE OF ty_videojuego,
*      ls_videojuego TYPE ty_videojuego.
*
*ls_videojuego-titulo = 'GTA VI'.
*ls_videojuego-precio = '99.90'.
*APPEND ls_videojuego TO lt_videojuego.
*
*ls_videojuego-titulo = 'The Witcher 4'.
*ls_videojuego-precio = '79.90'.
*APPEND ls_videojuego TO lt_videojuego.
*
*ls_videojuego-titulo = 'Red Dead Redemption 2'.
*ls_videojuego-precio = '20.90'.
*APPEND ls_videojuego TO lt_videojuego.
*
*ls_videojuego-titulo = 'Blasphemous 3'.
*ls_videojuego-precio = '24.90'.
*APPEND ls_videojuego TO lt_videojuego.
*
*FIELD-SYMBOLS: <fs_videojuego> TYPE ty_videojuego.
*
*" El 20% se calcula o multiplicando por 0.8 o a   <fs_videojuego>-precio = <fs_ videojuego>-precio - ( <fs_videojuego>-precio * '0.2' )
*
*LOOP AT lt_videojuego ASSIGNING <fs_videojuego>.
*  <fs_videojuego>-precio = <fs_videojuego>-precio * '0.8'.
*ENDLOOP.
*
*LOOP AT lt_videojuego INTO ls_videojuego.
*    out->write( | El nuevo precio de { ls_videojuego-titulo } es: { ls_videojuego-precio } | ).
*ENDLOOP.






"2. (Intermedio) — El equipo de una expedición
"Declara con TYPES/DATA una estructura ty_expedicionario con los campos nombre (texto),
"oxigeno_restante (entero) y estado (texto), y su tabla lt_expedicion. Añade 5 miembros del equipo con distintos niveles de oxigeno_restante
"(algunos altos, otros bajos), dejando estado vacío de momento. Usando LOOP AT ... ASSIGNING, recorre la tabla y, con un IF,
"actualiza el campo estado directamente sobre la fila original: si oxigeno_restante es menor que 20, asigna 'RETIRADA INMEDIATA';
"en caso contrario, asigna 'CONTINUA'.
"Después, usando READ TABLE con declaración inline,
"busca si existe algún expedicionario concreto por nombre y muestra su estado actualizado con pipes.

*TYPES: BEGIN OF ty_expedicionario,
*        nombre              TYPE string,
*        oxigeno_restante    TYPE i,
*        estado              TYPE string,
*       END OF ty_expedicionario.
*
*DATA: lt_expedicionario TYPE TABLE OF ty_expedicionario,
*      ls_expedicionario TYPE ty_expedicionario.
*
*ls_expedicionario-nombre            = 'LuisCA'.
*ls_expedicionario-oxigeno_restante  = 16.
*ls_expedicionario-estado            = ''.
*APPEND ls_expedicionario TO lt_expedicionario.
*
*ls_expedicionario-nombre            = 'Juan'.
*ls_expedicionario-oxigeno_restante  = 47.
*ls_expedicionario-estado            = ''.
*APPEND ls_expedicionario TO lt_expedicionario.
*
*ls_expedicionario-nombre            = 'Alicia'.
*ls_expedicionario-oxigeno_restante  = 61.
*ls_expedicionario-estado            = ''.
*APPEND ls_expedicionario TO lt_expedicionario.
*
*ls_expedicionario-nombre            = 'Maria'.
*ls_expedicionario-oxigeno_restante  = 32.
*ls_expedicionario-estado            = ''.
*APPEND ls_expedicionario TO lt_expedicionario.
*
*ls_expedicionario-nombre            = 'Pedro'.
*ls_expedicionario-oxigeno_restante  = 28.
*ls_expedicionario-estado            = ''.
*APPEND ls_expedicionario TO lt_expedicionario.
*
*FIELD-SYMBOLS: <fs_expedicionario> TYPE ty_expedicionario.
*
*
*LOOP AT lt_expedicionario ASSIGNING <fs_expedicionario>.
* IF  <fs_expedicionario>-oxigeno_restante < 20.
*     <fs_expedicionario>-estado = 'RETIRADA INMEDIATA'.
*     ELSE.
*     <fs_expedicionario>-estado = 'CONTINUA'.
*     ENDIF.
*ENDLOOP.
*
*READ TABLE lt_expedicionario ASSIGNING FIELD-SYMBOL(<fs_expedicionario_buscado>)
*     WITH KEY nombre = 'LuisCA'.
*        IF sy-subrc = 0.
*            out->write( |El estado de { <fs_expedicionario_buscado>-nombre } es: { <fs_expedicionario_buscado>-estado }| ).
*        ELSE.
*            out->write( |No se encontró ningún expedicionario con ese nombre| ).
*        ENDIF.


"3. (Difícil) — El sistema de facturación de un taller mecánico
"Declara con TYPES/DATA una estructura ty_reparacion con los campos id_reparacion (entero), coste (decimal) y prioridad (texto),
"y su tabla lt_reparaciones.
"Usando DO 8 TIMES, genera reparaciones donde id_reparacion sea el número de vuelta,
"coste sea el número de vuelta multiplicado por 35.80, y prioridad se calcule con CASE sobre el resto de dividir el número de vuelta entre
"3:
" 'URGENTE' si el resto es 0,
"'NORMAL' si es 1,
" 'BAJA' si es 2.
"Añade cada una con APPEND. Después, usando LOOP AT ... ASSIGNING con WHERE prioridad = 'URGENTE',
"aplica un recargo del 15% al coste de cada reparación urgente directamente sobre la fila original.
"Finalmente, recorre toda la tabla con un LOOP AT normal y muestra con pipes un resumen de cada reparación
"(id, coste final, prioridad), y al terminar, muestra cuántas reparaciones en total quedaron con prioridad 'URGENTE'.

*TYPES: BEGIN OF ty_reparacion,
*            id_reparacion       TYPE i,
*            coste               TYPE p LENGTH 10 DECIMALS 2,
*            prioridad           TYPE string,
*       END OF ty_reparacion.
*
*DATA: lt_reparacion TYPE TABLE OF ty_reparacion,
*      ls_reparacion TYPE ty_reparacion,
*      lv_contador   TYPE i,
*      lv_resto      TYPE i.
*
*DO 8 TIMES.
*    lv_contador += 1.
*    ls_reparacion-id_reparacion = lv_contador.
*       ls_reparacion-coste = lv_contador * '35.80'.
*       lv_resto = ls_reparacion-id_reparacion MOD 3.
*            CASE lv_resto.
*                WHEN 0.
*                    ls_reparacion-prioridad = 'URGENTE'.
*                WHEN 1.
*                    ls_reparacion-prioridad = 'NORMAL'.
*                WHEN 2.
*                    ls_reparacion-prioridad = 'BAJA'.
*            ENDCASE.
*   APPEND ls_reparacion TO lt_reparacion.
*ENDDO.
*
*LOOP AT lt_reparacion ASSIGNING FIELD-SYMBOL(<fs_reparacion>) WHERE prioridad = 'URGENTE'.
*  <fs_reparacion>-coste = <fs_reparacion>-coste + ( <fs_reparacion>-coste * '0.15' ).
*ENDLOOP.
*
*DATA: lv_contador_urgentes TYPE i.
*
*LOOP AT lt_reparacion INTO ls_reparacion.
*  out->write( |El ID { ls_reparacion-id_reparacion } tiene un coste final de { ls_reparacion-coste } y la prioridad es: { ls_reparacion-prioridad }| ).
*        IF ls_reparacion-prioridad = 'URGENTE'.
*            lv_contador_urgentes = lv_contador_urgentes + 1.
*        ENDIF.
*ENDLOOP.
*out->write( |Las reparaciones en estado 'URGENTE' son un total de: { lv_contador_urgentes }| ).



"4. (Muy muy muy difícil) — El centro de control de una carrera de relevos
"Declara con TYPES/DATA una estructura ty_corredor con los campos dorsal (entero), tiempo_vuelta (decimal),
"equipo (texto) y estado (texto), y su tabla lt_corredores. Usando DO 10 TIMES, genera corredores donde dorsal sea el número de vuelta,
"tiempo_vuelta sea el resultado de 50 menos el número de vuelta multiplicado por 1.25 (para que varíen los tiempos),
"equipo se calcule con CASE sobre el resto de dividir el dorsal entre 2 ('ROJO' si es par, 'AZUL' si es impar),
"y estado se deje inicialmente vacío. Añade cada corredor con APPEND. Después, usando LOOP AT ... ASSIGNING sin filtro,
"recorre toda la tabla y, con un IF anidado combinando condiciones lógicas, actualiza estado directamente sobre la fila original:
"si tiempo_vuelta es menor que 40 Y el equipo es 'ROJO', asigna 'CLASIFICADO';
"si tiempo_vuelta es menor que 40 Y el equipo es 'AZUL', asigna 'CLASIFICADO'
"también, pero antes de asignarlo comprueba con un READ TABLE (por dorsal, usando declaración inline)
"si ya existe un corredor del equipo 'ROJO' con un tiempo_vuelta mejor (menor); si es así, asigna en su lugar 'DESCALIFICADO POR EQUIPO'.
"Para cualquier otro caso, asigna 'ELIMINADO'.
"Al terminar, recorre la tabla de nuevo con LOOP AT ... WHERE estado = 'CLASIFICADO' y muestra con pipes el resumen de los clasificados,
"junto con un contador final de cuántos corredores de cada equipo ('ROJO' y 'AZUL') lograron clasificarse.

TYPES: BEGIN OF ty_corredor,
            dorsal          TYPE i,
            tiempo_vuelta   TYPE p LENGTH 10 DECIMALS 2,
            equipo          TYPE string,
            estado          TYPE string,
       END OF ty_corredor.

DATA: lt_corredor        TYPE TABLE OF ty_corredor,
      ls_corredor        TYPE ty_corredor,
      lv_resto           TYPE i,
      lv_vuelta_rojo     TYPE i,
      lv_vuelta_azul     TYPE i.

DO 10 TIMES.
    ls_corredor-dorsal = sy-index.
    ls_corredor-tiempo_vuelta = 50 - ( sy-index * '1.25' ).
    lv_resto = ls_corredor-dorsal MOD 2.
    CASE lv_resto.
        WHEN 0.
            ls_corredor-equipo = 'ROJO'.
        WHEN OTHERS.
            ls_corredor-equipo = 'AZUL'.
    ENDCASE.
    APPEND ls_corredor TO lt_corredor.
ENDDO.

LOOP AT lt_corredor ASSIGNING FIELD-SYMBOL(<fs_corredor>).

  IF <fs_corredor>-tiempo_vuelta < 40.
    READ TABLE lt_corredor INTO DATA(ls_corredor_aux) WITH KEY equipo = <fs_corredor>-tiempo_vuelta.

        IF sy-subrc = 0.
            IF ls_corredor_aux-tiempo_vuelta < <fs_corredor>-tiempo_vuelta.
               <fs_corredor>-estado = 'DESCALIFICADO'.
            ELSE.
               <fs_corredor>-estado = 'CLASIFICADO'.
            ENDIF.
        ENDIF:
  ELSE.



  ENDMETHOD.
ENDCLASS.
