import 'package:sinpe_verify_admin_web/core/entities/app_user.dart';
import 'package:sinpe_verify_admin_web/features/side_menu/domain/entities/menu_section_entity.dart';

abstract interface class SideMenuRepository {
  /// Menú que corresponde al usuario según su rol y sus permisos.
  /// Lanza [SideMenuFailure] si no se puede obtener.
  Future<List<MenuSectionEntity>> getMenu(AppUser user);
}
