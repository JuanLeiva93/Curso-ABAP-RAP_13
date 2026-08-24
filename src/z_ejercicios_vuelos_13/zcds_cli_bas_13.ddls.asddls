@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Ejercicio basico clientes'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZCDS_cli_bas_13 
    as select from /dmo/customer
    
{
    concat_with_space( first_name, last_name, 1) as Apellido,
    city as Ciudad,
    country_code as Codigo_pais  
}
