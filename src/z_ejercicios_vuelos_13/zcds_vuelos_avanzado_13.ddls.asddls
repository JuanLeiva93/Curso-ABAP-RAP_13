@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'ejercicio avanzado 21/07/26'
@Metadata.ignorePropagatedAnnotations: true
define view entity zcds_vuelos_avanzado_13 
     with parameters p_fecha : abap.dats 
        as select from /dmo/booking as b
            inner join /dmo/customer as c
                on b.customer_id = c.customer_id

{

    c.first_name,
        count ( * ) as numero_reservas,
        @Semantics.amount.currencyCode:'Moneda'
        sum(b.flight_price) as suma,


        
case
when sum(b.flight_price) < 1000 then 'Ocasional'
when sum(b.flight_price) between 1000 and 5000 then 'Frecuente'
when sum(b.flight_price) > 5000 then 'VIP'
else 'No es cliente'
end as tipo_cliente,

        b.currency_code as moneda

}
where b.flight_date  >$parameters.p_fecha

group by
b.currency_code,
c.first_name
