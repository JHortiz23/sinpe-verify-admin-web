// TEMPORAL: solo para capturas. Borrar al terminar.
import 'package:flutter/material.dart';
import 'package:flutter_web_plugins/url_strategy.dart';
import 'package:sinpe_verify_admin_web/application/injector.dart';
import 'package:sinpe_verify_admin_web/core/session/app_session.dart';
import 'package:sinpe_verify_admin_web/features/login/domain/entities/login_credentials_entity.dart';
import 'package:sinpe_verify_admin_web/features/login/domain/value_objects/username.dart';
import 'package:sinpe_verify_admin_web/main.dart';

Future<void> main() async {
  usePathUrlStrategy();
  final as = Uri.base.queryParameters['as'];
  if (as != null) {
    final user = await Injector.loginUseCase(
      LoginCredentialsEntity(username: Username(as), password: '123', rememberMe: false),
    );
    AppSession.instance.signIn(user);
  }
  runApp(const SinpeVerifyApp());
}
