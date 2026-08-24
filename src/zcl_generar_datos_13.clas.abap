CLASS zcl_generar_datos_13 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_GENERAR_DATOS_13 IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

 " Limpiar datos previos (por si se ejecuta varias veces)
    DELETE FROM zclientes_13.
    DELETE FROM zpedidos_13.

    " ---------- CLIENTES ----------
    DATA lt_clientes TYPE TABLE OF zclientes_13.

    lt_clientes = VALUE #(
      ( cliente_id = '0001' nombre = 'Ana Garcia'      ciudad = 'Sevilla' )
      ( cliente_id = '0002' nombre = 'Luis Perez'      ciudad = 'Huelva' )
      ( cliente_id = '0003' nombre = 'Marta Ruiz'      ciudad = 'Cadiz' )
      ( cliente_id = '0004' nombre = 'Pedro Sanchez'   ciudad = 'Sevilla' )
      ( cliente_id = '0005' nombre = 'Lucia Fernandez' ciudad = 'Granada' )
      ( cliente_id = '0006' nombre = 'Javier Torres'   ciudad = 'Huelva' )
      ( cliente_id = '0007' nombre = 'Sara Jimenez'    ciudad = 'Malaga' )
      ( cliente_id = '0008' nombre = 'Diego Morales'   ciudad = 'Sevilla' )
    ).

    INSERT zclientes_13 FROM TABLE @lt_clientes.

    " ---------- PEDIDOS ----------
    DATA lt_pedidos TYPE TABLE OF zpedidos_13.

    lt_pedidos = VALUE #(
      ( pedido_id = '0001' cliente_id = '0001' producto = 'Portatil'      importe = '899.00'  fecha = '20260115' )
      ( pedido_id = '0002' cliente_id = '0001' producto = 'Raton'         importe = '25.50'   fecha = '20260118' )
      ( pedido_id = '0003' cliente_id = '0002' producto = 'Monitor'       importe = '210.00'  fecha = '20260120' )
      ( pedido_id = '0004' cliente_id = '0002' producto = 'Teclado'       importe = '45.00'   fecha = '20260122' )
      ( pedido_id = '0005' cliente_id = '0003' producto = 'Auriculares'   importe = '60.00'   fecha = '20260125' )
      ( pedido_id = '0006' cliente_id = '0004' producto = 'Tablet'        importe = '320.00'  fecha = '20260128' )
      ( pedido_id = '0007' cliente_id = '0004' producto = 'Funda tablet'  importe = '18.00'   fecha = '20260130' )
      ( pedido_id = '0008' cliente_id = '0005' producto = 'Impresora'     importe = '150.00'  fecha = '20260201' )
      ( pedido_id = '0009' cliente_id = '0006' producto = 'Silla oficina' importe = '210.00'  fecha = '20260203' )
      ( pedido_id = '0010' cliente_id = '0007' producto = 'Portatil'      importe = '750.00'  fecha = '20260205' )
      ( pedido_id = '0011' cliente_id = '0007' producto = 'Mochila'       importe = '35.00'   fecha = '20260207' )
      ( pedido_id = '0012' cliente_id = '0008' producto = 'Monitor'       importe = '195.00'  fecha = '20260210' )
      ( pedido_id = '0013' cliente_id = '0001' producto = 'Webcam'        importe = '40.00'   fecha = '20260212' )
      ( pedido_id = '0014' cliente_id = '0003' producto = 'Portatil'      importe = '910.00'  fecha = '20260215' )
      ( pedido_id = '0015' cliente_id = '0005' producto = 'Raton'         importe = '22.00'   fecha = '20260218' )
      ( pedido_id = '0016' cliente_id = '0005' producto = 'Teclado LED'   importe = '49.90'   fecha = '20260221' )
    ).

    INSERT zpedidos_13 FROM TABLE @lt_pedidos.

    out->write( |Insertados { lines( lt_clientes ) } clientes y { lines( lt_pedidos ) } pedidos.| ).

*    ### 1️⃣ "El cliente que cambia de ciudad"
*Recupera con SELECT SINGLE el registro completo del cliente '0001' de ZCLIENTE_XX.
*Muéstralo con out->write().
*Después, modifica su campo ciudad a 'SEVILLA' usando UPDATE ... SET.
*Vuelve a hacer el SELECT SINGLE y comprueba que el cambio se ha aplicado.

*SELECT SINGLE *
*  FROM zclientes_13
*  WHERE cliente_id = '0001'
*  INTO @DATA(ls_clientes).
*
*IF sy-subrc = 0.
*  out->write( 'Se encontró el cliente:' ).
*  out->write( ls_clientes ).
*ELSE.
*  out->write( 'No se encontró el cliente.' ).
*  RETURN.
*ENDIF.
*
*UPDATE zclientes_13
*SET ciudad = 'Huelva'
*    WHERE cliente_id = '0001'.
*
*IF sy-subrc = 0.
*  out->write( 'Ciudad actualizada correctamente'  ).
*ELSE.
*  out->write( 'Error al actualizar la ciudad.' ).
*ENDIF.
*
*CLEAR ls_clientes.
*
*SELECT SINGLE *
*  FROM zclientes_13
*  WHERE cliente_id = '0001'
*  INTO @ls_clientes.
*
*IF sy-subrc = 0.
*  out->write( 'Se ha actualizado el cliente, ahora es:' ).
*  out->write( ls_clientes ).
*ENDIF.

*### 2 "Pedido nuevo para un cliente existente" ###

*Elige un cliente_id que ya exista en ZCLIENTE_XX (compruébalo con Data Preview).
*Inserta una fila nueva en ZPEDIDO_XX con INSERT, usando ese cliente_id,
*un pedido_id que no exista todavía ('0016'), y datos inventados de producto e importe.
*Después haz un JOIN ZPEDIDO_XX + ZCLIENTE_XX filtrando por ese pedido_id para comprobar
*que aparece con el nombre del cliente correcto.

*DATA  ls_pedido_2 TYPE zpedidos_13.
*      ls_pedido_2-cliente_id = '0005'.
*      ls_pedido_2-pedido_id = '0016'.
*      ls_pedido_2-producto = 'Auriculares'.
*      ls_pedido_2-importe = '119.90'.
*      ls_pedido_2-fecha  = '20260505'.
*
*
*INSERT zpedidos_13 FROM @ls_pedido_2.
*
*IF sy-subrc = 0.
*out->write( | Pedido insertado correctamente: | ).
*
*SELECT FROM zpedidos_13 as p
*    INNER JOIN zclientes_13 as c
*        ON c~cliente_id = p~cliente_id
*            FIELDS p~cliente_id, p~producto, c~nombre
*            INTO TABLE @DATA(lt_pedido_cliente_2).
*
*IF sy-subrc = 0.
*out->write( lt_pedido_cliente_2 ).
*ELSE.
*out->write( 'Error al insertar el pedido, revise los datos' ).
*ENDIF.
*ELSE.
*out->write( 'Error de lectura. revise los datos' ).
*ENDIF.
*
*### 4️⃣ "Sube el importe a un cliente concreto"
*Usando UPDATE ... WHERE, sube un 10% el importe de todos los pedidos del cliente '0001'.
*Antes y después, haz un SELECT con SUM( importe ) filtrado por ese cliente_id para
*comprobar visualmente que el total ha subido.

*Pasos:* 1) SELECT con SUM antes · 2) UPDATE con cálculo importe = importe * '1.1' · 3) SELECT con SUM después · 4) comparar.

*DATA: lv_id_cliente = '0001'.
*SELECT FROM zpedidos_13
*FIELDS SUM( importe )
*WHERE cliente_id = @lv_id_cliente
*INTO @DATA(lv_importe_4).
*
*IF sy-subrc = 0.
*out->write( | El importe inicial es: { lv_importe_4 } € | ).
*ELSE.
*out->write( | El cliente { lv_id_cliente } no existe | ).
*ENDIF.
*
*DATA lv_mult TYPE p DECIMALS 4.
*    lv_mult = 1 / '1.10'.
*
*    UPDATE zpedidos_13
*    SET importe = division( importe, @lv_mult, 2 )
*    WHERE cliente_id = '0001'.

*5

*DATA  ls_pedido_5 TYPE zpedidos_13.
*      ls_pedido_5-cliente_id = '9999'.
*      ls_pedido_5-pedido_id = '0017'.
*      ls_pedido_5-producto = 'Cargador'.
*      ls_pedido_5-importe = '29.90'.
*      ls_pedido_5-fecha  = '20260520'.
*
*
*INSERT zpedidos_13 FROM @ls_pedido_5.
*
*IF sy-subrc = 0.
*out->write( | Pedido insertado correctamente: | ).
*
*SELECT FROM zpedidos_13 as p
*    INNER JOIN zclientes_13 as c
*        ON c~cliente_id = p~cliente_id
*            FIELDS p~cliente_id, p~producto, c~nombre
*            INTO TABLE @DATA(lt_pedido_cliente_5).
*
*IF sy-subrc = 0.
*out->write( '===> INNER JOIN <===' ).
*ELSE.
*out->write( lt_pedido_cliente_5 ).
*
*out->write( 'Error al insertar el pedido, revise los datos' ).
*ENDIF.
*ELSE.
*out->write( 'Error de lectura. revise los datos' ).
*ENDIF.
*
*SELECT FROM zpedidos_13 as p
*    LEFT JOIN zclientes_13 as c
*        ON c~cliente_id = p~cliente_id
*            FIELDS p~cliente_id, p~producto, c~nombre
*            INTO TABLE @DATA(lt_pedido_cliente_5L).
*
*IF sy-subrc = 0.
*out->write( '===> LEFT JOIN <===' ).
*out->write( lt_pedido_cliente_5L ).
*ELSE.
*out->write( 'Error al insertar el pedido, revise los datos' ).
*ENDIF.

SELECT FROM zpedidos_13 as p
    INNER JOIN zclientes_13 as c
        on p~cliente_id = c~cliente_id
    FIELDS c~nombre, SUM( p~importe ) as suma
GROUP BY c~nombre
ORDER BY suma DESCENDING
    INTO TABLE @DATA(lt_join6_13).

IF sy-subrc = 0.
READ TABLE lt_join6_13 INTO DATA(ls_join6_13) INDEX 1.
    IF sy-subrc = 0.
        out->write( ls_join6_13 ).
    ELSE.
        out->write( 'Fallo en el READ' ).
    ENDIF.
ELSE.
out->write( 'Fallo en el JOIN' ).
ENDIF.


ENDMETHOD.
ENDCLASS.
