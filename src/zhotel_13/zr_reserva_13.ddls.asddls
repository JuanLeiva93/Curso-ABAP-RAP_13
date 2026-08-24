@AccessControl.authorizationCheck: #MANDATORY
@Metadata.allowExtensions: true
@ObjectModel.sapObjectNodeType.name: 'ZRESERVA_RAP_13'
@EndUserText.label: '###GENERATED Core Data Service Entity'
define root view entity ZR_RESERVA_13
  as select from ZRESERVA_13
{
  key id_reserva as IdReserva,
  num_habitacion as NumHabitacion,
  cliente as Cliente,
  estado as Estado,
  @Semantics.user.createdBy: true
  created_by as CreatedBy,
  @Semantics.user.lastChangedBy: true
  last_changed_by as LastChangedBy,
  @Semantics.systemDateTime.localInstanceLastChangedAt: true
  local_last_changed_at as LocalLastChangedAt,
  @Semantics.systemDateTime.lastChangedAt: true
  last_changed_at as LastChangedAt
}
