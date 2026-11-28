import 'package:sinpe_verify_admin_web/features/login/data/datasources/login_mock_datasource.dart';
import 'package:sinpe_verify_admin_web/features/login/data/repositories/login_repository_impl.dart';
import 'package:sinpe_verify_admin_web/features/login/domain/use_cases/login_use_case.dart';
import 'package:sinpe_verify_admin_web/features/side_menu/data/datasources/side_menu_mock_datasource.dart';
import 'package:sinpe_verify_admin_web/features/side_menu/data/repositories/side_menu_repository_impl.dart';
import 'package:sinpe_verify_admin_web/features/side_menu/domain/use_cases/get_side_menu_use_case.dart';

/// Punto único donde se arman las dependencias (datasource → repositorio →
/// caso de uso).
///
/// Por ahora usa datasources de prueba. Al conectar el backend, solo se
/// cambia aquí el datasource mock por el remoto; las pantallas no cambian.
/// Se reemplazará por la inyección de la librería de estado que se elija.
abstract final class Injector {
  // ** Login ** //
  static const LoginUseCase loginUseCase =
      LoginUseCase(LoginRepositoryImpl(LoginMockDataSource()));

  // ** Menú lateral ** //
  static const GetSideMenuUseCase getSideMenuUseCase =
      GetSideMenuUseCase(SideMenuRepositoryImpl(SideMenuMockDataSource()));
}
