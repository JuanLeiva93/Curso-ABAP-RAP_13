@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Ejercicio Medio Clientes'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZCDS_cli_med_13 
    with parameters p_pais : abap.char(3) 
        as select from /dmo/agency as a
            inner join /dmo/travel as t
                    on a.agency_id = t.agency_id
                         inner join /dmo/booking as b
                            on t.customer_id = b.customer_id
                    
{
     a.name,
        count ( * ) as numero_reservas,
        @Semantics.amount.currencyCode:'Moneda'
        avg(t.total_price as abap.curr(16,2)) as media,
        @Semantics.amount.currencyCode:'Moneda'
        sum(t.total_price) as suma,
        
                t.currency_code as moneda
}

where a.country_code =$parameters.p_pais

group by
a.name,
t.currency_code 
