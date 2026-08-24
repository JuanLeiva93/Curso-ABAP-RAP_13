CLASS zcl_segunda_clase_13 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_SEGUNDA_CLASE_13 IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

  "*1. (Simple)*
"Define con TYPES una estructura ty_producto con los campos nombre (texto) y precio (decimal),
"y una tabla tt_productos de ese tipo. Declara las variables correspondientes con DATA.
"Añade 3 productos a la tabla con APPEND. Usando LOOP AT, recorre la tabla y muestra con out->write( ) el nombre de cada producto.

*TYPES: BEGIN OF ty_producto,
*    nombre TYPE string,
*    precio TYPE p LENGTH 10 DECIMALS 2,
*      END OF ty_producto.
*
*DATA: lt_productos TYPE TABLE OF ty_producto.
*DATA: ls_producto TYPE ty_producto.
*
*ls_producto-nombre = 'Monitor MSI 4K'.
*ls_producto-precio = '129.95'.
*APPEND ls_producto TO lt_productos.
*
*ls_producto-nombre = 'Teclado mecánico Razer'.
*ls_producto-precio = '54.95'.
*APPEND ls_producto TO lt_productos.
*
*ls_producto-nombre = 'Ratón Razer'.
*ls_producto-precio = '39.90'.
*APPEND ls_producto TO lt_productos.
*
*LOOP AT lt_productos INTO ls_producto.
*out->write( ls_producto-nombre ).
*ENDLOOP.


*2. (Intermedio)*
"Define con TYPES una estructura ty_empleado con los campos nombre (texto) y salario (decimal),
"y una tabla tt_empleados de ese tipo. Añade 4 empleados a la tabla con salarios distintos.
"Usando LOOP AT, recorre la tabla y, con un IF dentro del bucle, muestra con out->write( ) únicamente el nombre de los empleados cuyo salario sea mayor que 2000.

*TYPES: BEGIN OF ty_empleado,
*    nombre  TYPE string,
*    salario TYPE p LENGTH 10 DECIMALS 2,
*      END OF ty_empleado.
*
*DATA: lt_empleados TYPE TABLE OF ty_empleado.
*DATA: ls_empleado TYPE ty_empleado.
*
*ls_empleado-nombre = 'Carlos Martínez'.
*ls_empleado-salario = '1651.93'.
*APPEND ls_empleado TO lt_empleados.
*
*ls_empleado-nombre = 'Alicia Pérez'.
*ls_empleado-salario = '2074.26'.
*APPEND ls_empleado TO lt_empleados.
*
*ls_empleado-nombre = 'Raúl Fernández'.
*ls_empleado-salario = '2150.89'.
*APPEND ls_empleado TO lt_empleados.
*
*ls_empleado-nombre = 'Nieves Ornela'.
*ls_empleado-salario = '1408.65'.
*APPEND ls_empleado TO lt_empleados.
*
*LOOP AT lt_empleados INTO ls_empleado.
*    IF ls_empleado-salario > 2000.
*out->write( ls_empleado-nombre ).
*    ENDIF.
*ENDLOOP.

*3. (Difícil)*
"Define con TYPES una estructura ty_pedido con los campos id_pedido (entero),
"importe (decimal) y estado (texto), y una tabla tt_pedidos de ese tipo. Usando un DO 6 TIMES,
"genera pedidos donde id_pedido sea el número de vuelta,
"importe sea el resultado de multiplicar el número de vuelta por 45.30,
"y estado se calcule con CASE sobre el resto de dividir el número de vuelta entre 3:
"si el resto es 0, 'ENVIADO';
"si es 1, 'PENDIENTE';
"si es 2, 'CANCELADO'.
"Añade cada pedido a la tabla con APPEND.
"Después, usando LOOP AT, recorre toda la tabla y muestra con out->write( ) solo los pedidos cuyo estado sea 'PENDIENTE',
"junto con su importe. Al terminar el bucle, muestra también con out->write( ) cuántos pedidos en total quedaron 'PENDIENTE'
"(usa un contador que incrementes dentro del IF).

*TYPES: BEGIN OF ty_pedido,
*    id_pedido   TYPE i,
*    importe     TYPE p LENGTH 10 DECIMALS 2,
*    estado      TYPE string,
*       END OF ty_pedido.
*
*DATA: lt_pedidos                 TYPE TABLE OF ty_pedido,
*      ls_pedido                  TYPE ty_pedido,
*      lv_contador                TYPE i,
*      lv_resto                   TYPE i.
*
*
*DO 6 TIMES.
*    lv_contador += 1.
*    ls_pedido-id_pedido = lv_contador.
*    ls_pedido-importe = lv_contador * '45.30'.
*    lv_resto = lv_contador MOD 3.
*        CASE lv_resto.
*            WHEN 0.
*                ls_pedido-estado = 'ENVIADO'.
*            WHEN 1.
*                ls_pedido-estado = 'PENDIENTE'.
*            WHEN 2.
*                ls_pedido-estado = 'CANCELADO'.
*        ENDCASE.
*APPEND ls_pedido TO lt_pedidos.
*ENDDO.
*
*
**LOOP AT lt_pedidos INTO ls_pedido.
**    IF ls_pedido-estado = 'PENDIENTE'.
**       out->write( | El ID es: { ls_pedido-id_pedido } y el importe: { ls_pedido-importe } | ).
**ENDIF.
**ENDLOOP.
*
*READ TABLE lt_pedidos INTO ls_pedido WITH KEY importe = '140.90'.
*    IF sy-subrc = 0.
*        out->write( | El pedido con ese importe corresponde al ID: { ls_pedido-id_pedido }| ).
*    ELSE.
*        out->write( |No se encontró el pedido con ese importe| ).
*    ENDIF.


***********************************************************************************************************************************************


***1. (Fácil)*
**Declara con TYPES/DATA una estructura ty_producto con los campos nombre (texto) y precio (decimal),
**y su correspondiente tabla lt_producto. Añade 4 productos con APPEND.
**Usando READ TABLE, busca el producto que ocupa la *posición 2* de la tabla (INDEX).
**Comprueba sy-subrc y, si lo encuentra, muestra con out->write( ) y pipes su nombre y precio; si no lo encuentra, muestra un mensaje indicándolo.

*TYPES: BEGIN OF ty_producto,
*        nombre      TYPE string,
*        precio      TYPE p LENGTH 10 DECIMALS 2,
*       END OF ty_producto.
*
*DATA: lt_productos TYPE TABLE OF ty_producto,
*      ls_producto TYPE ty_producto.
*
*      ls_producto-nombre = 'PS5 Slim'.
*      ls_producto-precio = '649.50'.
* APPEND ls_producto TO lt_productos.
*
*      ls_producto-nombre = 'GTA VI'.
*      ls_producto-precio = '99.90'.
* APPEND ls_producto TO lt_productos.
*
*      ls_producto-nombre = 'Mando DUALSHOCK'.
*      ls_producto-precio = '49.95'.
* APPEND ls_producto TO lt_productos.
*
*      ls_producto-nombre = 'Cargador Inalámbrico'.
*      ls_producto-precio = '34.95'.
* APPEND ls_producto TO lt_productos.
*
*READ TABLE lt_productos INTO ls_producto INDEX 2.
*    IF sy-subrc = 0.
*        out->write( |El producto correspondiente es: { ls_producto-nombre }| ).
*        ELSE.
*        out->write( |Producto no encontrado| ).
*    ENDIF.

**
***2. (Intermedio)*
**Declara con TYPES/DATA una estructura ty_empleado con los campos id_empleado (entero),
**nombre (texto) y departamento (texto),
**y su tabla lt_empleado.
**Añade 5 empleados con distintos id_empleado y departamento (por ejemplo 'VENTAS', 'IT', etc.).
**Usando READ TABLE con WITH KEY, busca el empleado cuyo id_empleado sea 3. Comprueba sy-subrc:
**si lo encuentra, muestra su nombre y departamento con out->write( );
**si no lo encuentra, muestra un aviso de que no existe ese empleado.

*TYPES: BEGIN OF ty_empleado,
*        id_empleado     TYPE i,
*        nombre          TYPE string,
*        departamento    TYPE string,
*       END OF ty_empleado.
*
*DATA: lt_empleados TYPE TABLE OF ty_empleado,
*      ls_empleado TYPE ty_empleado.
*
*      ls_empleado-id_empleado   = '1'.
*      ls_empleado-nombre        = 'Juan'.
*      ls_empleado-departamento  = 'Dirección'.
* APPEND ls_empleado TO lt_empleados.
*
*       ls_empleado-id_empleado   = '2'.
*      ls_empleado-nombre        = 'Laura'.
*      ls_empleado-departamento  = 'Subdirección'.
* APPEND ls_empleado TO lt_empleados.
*
*       ls_empleado-id_empleado   = '3'.
*      ls_empleado-nombre        = 'Luis'.
*      ls_empleado-departamento  = 'Ventas'.
* APPEND ls_empleado TO lt_empleados.
*
*       ls_empleado-id_empleado   = '4'.
*      ls_empleado-nombre        = 'Celia'.
*      ls_empleado-departamento  = 'Administración'.
* APPEND ls_empleado TO lt_empleados.
*
*       ls_empleado-id_empleado   = '5'.
*      ls_empleado-nombre        = 'Irene'.
*      ls_empleado-departamento  = 'IT'.
* APPEND ls_empleado TO lt_empleados.
*
* READ TABLE lt_empleados INTO ls_empleado WITH KEY id_empleado = 3.
*    IF sy-subrc = 0.
*        out->write( |El empleado con ese ID corresponde a { ls_empleado-nombre } en el departamento de { ls_empleado-departamento }| ).
*    ELSE.
*        out->write( |No se ha encontrado ningún registro de empleado| ).
*    ENDIF.



**
***3. (Difícil)*
**Declara con TYPES/DATA una estructura ty_pedido con los campos id_pedido (entero),
**importe (decimal) y estado (texto), y su tabla lt_pedido. Usando un DO 6 TIMES,
**genera pedidos donde id_pedido sea el número de vuelta,
**importe sea el número de vuelta multiplicado por 50.25, y estado se calcule con CASE sobre el resto de dividir el número de vuelta entre 2:
**'ENVIADO' si es par,
**'PENDIENTE' si es impar.
**Añade cada uno con APPEND. Después, declara una variable entera lv_id_buscado con el valor 4, y usando READ TABLE con WITH KEY,
**busca el pedido cuyo id_pedido coincida con lv_id_buscado *y además* cuyo estado sea 'PENDIENTE' (combina ambas condiciones en la misma cláusula WITH KEY).
**Comprueba sy-subrc: si lo encuentra, muestra su importe con out->write( ); si no lo encuentra, muestra un mensaje indicando que no hay ningún pedido pendiente con ese ID.

TYPES: BEGIN OF ty_pedido,
            id_pedido       TYPE i,
            importe         TYPE p LENGTH 10 DECIMALS 2,
            estado          TYPE string,
       END OF ty_pedido.

DATA: lt_pedidos    TYPE TABLE OF ty_pedido,
      ls_pedido     TYPE ty_pedido,
      lv_contador   TYPE i,
      lv_resto      TYPE i.




DO 6 TIMES.
       lv_contador += 1.
       ls_pedido-id_pedido = lv_contador.
       ls_pedido-importe = lv_contador * '50.25'.
       lv_resto = ls_pedido-id_pedido MOD 2.

            CASE lv_resto.
                WHEN 0.
                    ls_pedido-estado = 'Enviado'.
                WHEN 1.
                    ls_pedido-estado = 'Pendiente'.
            ENDCASE.
APPEND ls_pedido TO lt_pedidos.
ENDDO.

DATA lv_id_buscado  TYPE i  VALUE 1.

READ TABLE lt_pedidos INTO ls_pedido WITH KEY id_pedido = lv_id_buscado estado = 'Pendiente'.
    IF sy-subrc = 0.
        out->write( |El importe del pedido con el ID { lv_id_buscado } y ese estado corresponde a: { ls_pedido-importe }| ).
    ELSE.
        out->write( |Ningún pedido pendiente con el ID { lv_id_buscado } ni en estado Pendiente| ).
    ENDIF.

  ENDMETHOD.
ENDCLASS.
