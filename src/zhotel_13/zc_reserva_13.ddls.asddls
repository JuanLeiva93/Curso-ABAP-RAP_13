@Metadata.allowExtensions: true
@Metadata.ignorePropagatedAnnotations: true
@Endusertext: {
  Label: '###GENERATED Core Data Service Entity'
}
@Objectmodel: {
  Sapobjectnodetype.Name: 'ZRESERVA_RAP_13'
}
@AccessControl.authorizationCheck: #MANDATORY
define root view entity ZC_RESERVA_13
  provider contract TRANSACTIONAL_QUERY
  as projection on ZR_RESERVA_13
  association [1..1] to ZR_RESERVA_13 as _BaseEntity on $projection.IDRESERVA = _BaseEntity.IDRESERVA
{
  key IdReserva,
  NumHabitacion,
  Cliente,
  Estado,
  @Semantics: {
    User.Createdby: true
  }
  CreatedBy,
  @Semantics: {
    User.Lastchangedby: true
  }
  LastChangedBy,
  @Semantics: {
    Systemdatetime.Localinstancelastchangedat: true
  }
  LocalLastChangedAt,
  @Semantics: {
    Systemdatetime.Lastchangedat: true
  }
  LastChangedAt,
  _BaseEntity
}
