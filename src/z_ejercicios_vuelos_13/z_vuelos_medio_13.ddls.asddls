@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Ejercicio nivel medio 21/07/2026'
@Metadata.ignorePropagatedAnnotations: true
define view entity Z_VUELOS_MEDIO_13 
    with parameters p_fecha : abap.dats
        as select from /dmo/flight as f
            inner join /dmo/carrier as c 
                on f.carrier_id = c.carrier_id
            
         
{
    c.name as nombre,
        count ( * ) as numero_vuelos,
        
            @Semantics.amount.currencyCode:'moneda'
        avg(f.price as abap.curr(16,2)) as media,
        
            @Semantics.amount.currencyCode:'moneda'
        max(f.price) as maximo,
        
            @Semantics.amount.currencyCode:'moneda'
        min(f.price) as minimo,

        f.currency_code as moneda
}

where f.flight_date  <$parameters.p_fecha

group by c.name,  f.currency_code
