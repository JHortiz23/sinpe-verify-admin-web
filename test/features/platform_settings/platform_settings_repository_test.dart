import 'package:flutter_test/flutter_test.dart';
import 'package:sinpe_verify_admin_web/core/mock/platform_mock_db.dart';
import 'package:sinpe_verify_admin_web/core/value_objects/audit_action.dart';
import 'package:sinpe_verify_admin_web/core/value_objects/email_address.dart';
import 'package:sinpe_verify_admin_web/core/value_objects/phone_number.dart';
import 'package:sinpe_verify_admin_web/features/platform_activity/data/datasources/platform_activity_mock_datasource.dart';
import 'package:sinpe_verify_admin_web/features/platform_activity/data/repositories/platform_activity_repository_impl.dart';
import 'package:sinpe_verify_admin_web/features/platform_settings/data/datasources/platform_settings_mock_datasource.dart';
import 'package:sinpe_verify_admin_web/features/platform_settings/data/repositories/platform_settings_repository_impl.dart';
import 'package:sinpe_verify_admin_web/features/platform_settings/domain/entities/platform_settings_entity.dart';
import 'package:sinpe_verify_admin_web/features/platform_settings/domain/value_objects/expiry_warning_days.dart';

PlatformSettingsEntity _copy(
  PlatformSettingsEntity s, {
  bool? twoFactor,
  bool? autoBlock,
  int? days,
}) => PlatformSettingsEntity(
  supportEmail: s.supportEmail,
  supportPhone: s.supportPhone,
  expiryWarningDays: days == null
      ? s.expiryWarningDays
      : ExpiryWarningDays(days),
  autoBlockOnExpiry: autoBlock ?? s.autoBlockOnExpiry,
  notifyCompanyAdmins: s.notifyCompanyAdmins,
  require2faSuperAdmin: twoFactor ?? s.require2faSuperAdmin,
);

void main() {
  final now = DateTime.utc(2026, 12, 10, 16, 0);
  final repository = PlatformSettingsRepositoryImpl(
    PlatformSettingsMockDataSource(now: () => now),
  );

  setUp(PlatformMockDb.reset);

  test('valores iniciales: verificación en dos pasos activa (SPEC)', () async {
    final snapshot = await repository.getSettings();
    final s = snapshot.settings;
    expect(s.supportEmail, EmailAddress('soporte@sinpeverify.cr'));
    expect(s.supportPhone.formatted, '4000-1234');
    expect(s.expiryWarningDays.value, 30);
    expect(s.autoBlockOnExpiry, isTrue);
    expect(s.require2faSuperAdmin, isTrue);
    expect(snapshot.updatedAt, isNull);
  });

  test('guardar persiste, registra quién y queda en la auditoría', () async {
    final current = (await repository.getSettings()).settings;
    final next = PlatformSettingsEntity(
      supportEmail: EmailAddress('ayuda@sinpeverify.cr'),
      supportPhone: PhoneNumber('2222-3333'),
      expiryWarningDays: ExpiryWarningDays(15),
      autoBlockOnExpiry: current.autoBlockOnExpiry,
      notifyCompanyAdmins: false,
      require2faSuperAdmin: true,
    );

    final saved = await repository.saveSettings(next);
    expect(saved.settings, next);
    expect(saved.updatedBy, 'Marcela Vega');
    expect(saved.updatedAt, now);
    expect((await repository.getSettings()).settings, next);

    final activity = await PlatformActivityRepositoryImpl(
      PlatformActivityMockDataSource(now: () => now),
    ).getActivity();
    expect(activity.items.first.action, AuditAction.settingsUpdated);
  });

  test('detecta los cambios que bajan la protección', () async {
    final current = (await repository.getSettings()).settings;
    expect(current.turnsOffTwoFactor(_copy(current, twoFactor: false)), isTrue);
    expect(current.turnsOffAutoBlock(_copy(current, autoBlock: false)), isTrue);
    expect(current.turnsOffTwoFactor(_copy(current, days: 10)), isFalse);
    expect(current == _copy(current), isTrue);
    expect(current == _copy(current, days: 10), isFalse);
  });

  test('días de aviso entre 1 y 90', () {
    expect(ExpiryWarningDays.tryParse('30')?.value, 30);
    expect(ExpiryWarningDays.tryParse('0'), isNull);
    expect(ExpiryWarningDays.tryParse('91'), isNull);
    expect(ExpiryWarningDays.tryParse('abc'), isNull);
    expect(() => ExpiryWarningDays(100), throwsFormatException);
  });
}
