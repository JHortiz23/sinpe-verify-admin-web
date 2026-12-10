import 'package:sinpe_verify_admin_web/features/platform_settings/data/datasources/platform_settings_mock_datasource.dart';
import 'package:sinpe_verify_admin_web/features/platform_settings/data/models/platform_settings_model.dart';
import 'package:sinpe_verify_admin_web/features/platform_settings/domain/entities/platform_settings_entity.dart';
import 'package:sinpe_verify_admin_web/features/platform_settings/domain/errors/platform_settings_failure.dart';
import 'package:sinpe_verify_admin_web/features/platform_settings/domain/repositories/platform_settings_repository.dart';

class PlatformSettingsRepositoryImpl implements PlatformSettingsRepository {
  final PlatformSettingsDataSource _dataSource;

  const PlatformSettingsRepositoryImpl(this._dataSource);

  @override
  Future<PlatformSettingsSnapshot> getSettings() async {
    try {
      return PlatformSettingsModel.fromJson(await _dataSource.getSettings());
    } catch (_) {
      throw const PlatformSettingsLoadFailure();
    }
  }

  @override
  Future<PlatformSettingsSnapshot> saveSettings(
    PlatformSettingsEntity settings,
  ) async {
    try {
      final saved = await _dataSource.saveSettings(
        PlatformSettingsModel.toRows(settings),
      );
      return PlatformSettingsModel.fromJson(saved);
    } catch (_) {
      throw const PlatformSettingsSaveFailure();
    }
  }
}
