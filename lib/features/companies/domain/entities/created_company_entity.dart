/// Resultado de crear una compañía: lo que hay que entregarle al
/// administrador del comercio. La contraseña temporal solo se muestra esta
/// vez; se le pedirá cambiarla en el primer ingreso.
class CreatedCompanyEntity {
  final String companyId;
  final String companyCode;
  final String companyName;
  final String adminFullName;
  final String adminUsername;
  final String temporaryPassword;

  const CreatedCompanyEntity({
    required this.companyId,
    required this.companyCode,
    required this.companyName,
    required this.adminFullName,
    required this.adminUsername,
    required this.temporaryPassword,
  });

  @override
  String toString() =>
      'CreatedCompanyEntity($companyCode, admin: $adminUsername, password: ***)';
}
