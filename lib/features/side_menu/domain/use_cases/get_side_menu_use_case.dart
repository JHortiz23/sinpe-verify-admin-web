import 'package:sinpe_verify_admin_web/core/entities/app_user.dart';
import 'package:sinpe_verify_admin_web/features/side_menu/domain/entities/menu_section_entity.dart';
import 'package:sinpe_verify_admin_web/features/side_menu/domain/repositories/side_menu_repository.dart';

class GetSideMenuUseCase {
  final SideMenuRepository _repository;

  const GetSideMenuUseCase(this._repository);

  Future<List<MenuSectionEntity>> call(AppUser user) =>
      _repository.getMenu(user);
}
