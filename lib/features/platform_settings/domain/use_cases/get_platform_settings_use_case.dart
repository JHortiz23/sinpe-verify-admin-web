import 'package:sinpe_verify_admin_web/features/platform_settings/domain/entities/platform_settings_entity.dart';
import 'package:sinpe_verify_admin_web/features/platform_settings/domain/repositories/platform_settings_repository.dart';

class GetPlatformSettingsUseCase {
  final PlatformSettingsRepository _repository;

  const GetPlatformSettingsUseCase(this._repository);

  Future<PlatformSettingsSnapshot> call() => _repository.getSettings();
}
