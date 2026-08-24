@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Ejercicios 21/07/2026'
@Metadata.ignorePropagatedAnnotations: true
define view entity zcds_vuelos_basico_13 
    as select from /dmo/carrier
{
    carrier_id as ID_aerolinea,
    name as Nombre,
    currency_code as Moneda_Local
    
}
