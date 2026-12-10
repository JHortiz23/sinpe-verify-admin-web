import 'package:sinpe_verify_admin_web/features/licenses/data/datasources/licenses_mock_datasource.dart';
import 'package:sinpe_verify_admin_web/features/licenses/domain/entities/license_entity.dart';
import 'package:sinpe_verify_admin_web/features/licenses/domain/errors/licenses_failure.dart';
import 'package:sinpe_verify_admin_web/features/licenses/domain/repositories/licenses_repository.dart';

class LicensesRepositoryImpl implements LicensesRepository {
  final LicensesDataSource _dataSource;

  const LicensesRepositoryImpl(this._dataSource);

  @override
  Future<List<LicenseEntity>> getLicenses() async {
    try {
      final rows = await _dataSource.getLicenses();
      return [for (final r in rows) ?r.toEntity()]
        ..sort((a, b) => a.endsAt.compareTo(b.endsAt));
    } catch (_) {
      throw const LicensesLoadFailure();
    }
  }

  @override
  Future<DateTime> renewLicense(String companyId) async {
    try {
      return DateTime.parse(await _dataSource.renewLicense(companyId)).toUtc();
    } catch (_) {
      throw const LicenseRenewFailure();
    }
  }
}
