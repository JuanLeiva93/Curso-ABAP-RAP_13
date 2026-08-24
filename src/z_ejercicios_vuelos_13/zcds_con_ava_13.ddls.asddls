@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Ejercicio avanzado clientes'
@Metadata.ignorePropagatedAnnotations: true
define view entity zcds_con_ava_13 
    with parameters p_distancia : abap.dec(9,2)
        as select from /dmo/connection as con
            inner join /dmo/carrier as car
                on con.carrier_id = car.carrier_id
{
        car.name,
        count ( * ) as numero_reservas,
        avg(con.distance as abap.fltp(16,2)) as Media,


        
case
when avg(con.distance as abap.dec(12)) < 1000 then 'Corta'
when avg(con.distance as abap.dec(12)) between 1000 and 5000 then 'Media'
when avg(con.distance as abap.dec(12)) > 5000 then 'Larga'
else 'No hay ruta'
end as tipo_ruta

}
where con.distance  >$parameters.p_distancia

group by
car.name,
con.airport_from_id,
con.distance
