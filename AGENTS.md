# Reglas del proyecto — SINPE VERIFY (web)

Documento vivo con las reglas que cualquier asistente de IA (Claude, Copilot, Cursor, etc.) debe seguir en este repositorio. Si una regla cambia, se edita aquí.

## 1. Qué es SINPE VERIFY

SaaS multiempresa para comercios de Costa Rica que **verifica pagos SINPE Móvil leyendo la notificación del banco** (nunca la captura del comprador) y **construye sola la base de clientes** a partir de esos pagos.

- Roles: **Empleado** y **Administrador** (del comercio), **Super Admin** (de la plataforma). El cliente final no ingresa: solo existe como registro.
- Un comercio (compañía) tiene varios **locales**, cada uno con su número SINPE y su correo bancario.
- Este repo contiene **ambos paneles** en una sola app Flutter Web; se muestra uno u otro según el rol:
  - **Panel del comercio** (Administrador, Empleado): menú lateral claro, acento verde `#426B62`.
  - **Panel administrativo / SINPE VERIFY ADMIN** (Super Admin): menú lateral oscuro `#1C2422` y etiqueta "ADMIN" junto al logo.

## 2. Fuentes de verdad (leer antes de cada tarea)

1. [`docs/SPEC.md`](docs/SPEC.md): especificación funcional, reglas de negocio, modelo de datos, arquitectura y fases. **Manda sobre todo lo demás.**
2. [`docs/prototipo/SINPE_VERIFY_Prototipo.html`](docs/prototipo/SINPE_VERIFY_Prototipo.html): prototipo navegable (abrir en el navegador). Referencia visual y de comportamiento, **no código a copiar**. Usuarios de prueba con contraseña `sinpe2026`: `ana` (Empleado), `rocio` (Administrador), `admin` (Super Admin); hay más en "Cuentas de prueba".
3. [`docs/diseno/pantallas/*.png`](docs/diseno/pantallas/): capturas de las pantallas principales por rol.

Si el SPEC y el prototipo difieren, manda el SPEC. **Si algo no está en ninguno de los dos, preguntar antes de construirlo.** Ante una ambigüedad, elegir la opción más segura para el comercio.

## 3. Fase actual del proyecto

- **Solo frontend, sin backend.** No hay conexión a base de datos, Supabase ni API. Lo que en el futuro vendrá de la base se simula con **datos de prueba (mock)** en la capa `data/` (ver "Datos de prueba" en la sección 6). No agregar clientes HTTP ni conexiones reales a menos que se pida.
- **Usuarios de prueba** (contraseña de todos: `123`), en `features/login/data/datasources/login_mock_datasource.dart`:
  | Usuario | Rol | Quién es |
  | --- | --- | --- |
  | `superadmin` | Super Admin | Equipo de SINPE VERIFY (panel administrativo) |
  | `admin` | Administrador | Dueño del comercio, ve todos los locales |
  | `empleado` | Empleado | Empleado de un local |
- Esto se aparta del orden del SPEC ("migración → funciones del servidor → pantallas"): aquí se construye primero la UI. Al conectar el backend se retomará el orden del SPEC.
- **Gestión de estado: pendiente de decidir** (el SPEC sugiere Riverpod; `feature_template` usa Bloc). No introducir ninguna librería de estado hasta que se decida; preguntar si una tarea lo requiere. Mientras tanto:
  - Estado local de una pantalla: `StatefulWidget`.
  - Sesión global: `AppSession` (`core/session/app_session.dart`, un `ChangeNotifier`). El router la escucha.
  - Dependencias: `Injector` (`application/injector.dart`), armado manual datasource → repositorio → caso de uso.
- Paquete Dart: `sinpe_verify_admin_web`. Usar imports `package:sinpe_verify_admin_web/...`.

## 4. Reglas de negocio que afectan la UI

Resumen; el detalle está en la sección "Reglas de negocio fundamentales" del SPEC.

- **R1 · Los clientes se registran solos.** Nunca crear pantalla, botón, formulario ni acción para crear, importar o fusionar clientes.
- **R2 · Nombre y teléfono del cliente son de solo lectura**, con la etiqueta "Dato tomado del SINPE". Editables: notas internas, categoría manual (solo Administrador) y consentimiento de promociones.
- **R3 · Nada en la UI sugiere que una captura del comprador sirve para verificar.**
- **R4 · Estados de transacción** `pending` / `verified` / `observed` / `duplicate` (Pendiente, Verificado, Observado, Duplicado). Siempre **color + texto + ícono**, nunca solo color.
- **R6 · El Super Admin nunca ve datos personales de clientes de los comercios**, solo métricas agregadas.
- **R8 · El Empleado solo ve los locales que tiene asignados.**
- **Permisos:** lo que un rol no puede hacer se **oculta**; lo que puede ver pero no cambiar se muestra en **solo lectura con un candado discreto**. Ver la "Matriz de permisos" del SPEC. Permisos configurables por empleado: Historial, Reportes, Ver clientes, Notas internas.
- **Acciones destructivas** (suspender compañía, revocar accesos, cancelar licencia, desactivar empleado…) piden confirmación explicando la consecuencia concreta; botón destructivo en rojo.
- Nombres de entidades, campos y estados **exactamente como en "Modelo de datos"** del SPEC (inglés, `snake_case` en datos; `camelCase` en Dart). Si falta algo, proponer el cambio en vez de inventarlo.

## 5. Estructura de `lib/`

```
lib/
├── application/      # Configuración global de la app
│   ├── constants/    # assets.dart, endpoints (cuando existan)
│   ├── localization/ # app_localizations_setup.dart
│   ├── providers/    # providers globales (según la librería de estado que se elija)
│   ├── injector.dart # Injector: arma datasource → repositorio → caso de uso
│   ├── routes/       # routes.dart, route_names.dart (RouteNames / RoutePaths)
│   ├── theme/        # theme.dart (AppTheme, AppColorScheme, AppText), context_extensions.dart
│   └── application.dart  # barrel
├── core/             # Transversal sin UI de feature: entities (AppUser), session (AppSession), enums, errors, utils, network
│   └── core.dart     # barrel
├── features/         # Un directorio por feature
│   └── features.dart # barrel
├── l10n/             # .arb + archivos generados por gen-l10n
├── shared/           # Widgets reutilizables entre features
│   └── shared.dart   # barrel
└── main.dart
```

## 6. Features

**Toda feature nueva debe replicar exactamente la estructura de `lib/features/feature_template/`:**

```
lib/features/<feature_name>/
├── data/                # solo si la feature consume datos (hoy mock, mañana la base)
│   ├── datasources/     # <feature>_mock_datasource.dart (interfaz + implementación mock)
│   ├── models/          # <name>_model.dart (fromJson con nombres de columnas del SPEC → toEntity)
│   └── repositories/    # <feature>_repository_impl.dart
├── domain/
│   ├── entities/        # <name>_entity.dart
│   ├── errors/          # <feature>_failure.dart (sealed class + subclases)
│   ├── repositories/    # <feature>_repository.dart (contrato abstracto)
│   ├── use_cases/       # <feature>_use_case.dart
│   └── value_objects/   # validaciones de dominio
└── presentation/
    ├── blocs/           # ⚠ sujeto a cambio cuando se decida la librería de estado
    │   ├── <feature>_bloc/
    │   │   ├── <feature>_bloc.dart
    │   │   ├── <feature>_event.dart
    │   │   └── <feature>_state.dart
    │   └── <feature>_bloc.dart   # barrel que exporta bloc/event/state
    ├── pages/
    │   └── <feature>_page.dart   # solo composición y layout de la pantalla
    └── widgets/
        └── <feature>_<nombre>.dart  # widgets exclusivos de esta feature
```

Reglas:
- Carpetas y archivos en `snake_case`; clases en `PascalCase`.
- Reemplazar `template` / `example` por el nombre real de la feature; no dejar archivos de ejemplo.
- La capa `domain` no importa nada de `presentation` ni de Flutter UI.
- `presentation` nunca importa `data/`: obtiene los casos de uso desde `Injector`.

### Datos de prueba (mock)
Todo lo que en el futuro vendrá de la base se implementa ya con la arquitectura final, para que conectar el backend solo cambie el datasource:
- El datasource define una **interfaz** (`<Feature>DataSource`) y una implementación `<Feature>MockDataSource` con los datos en JSON usando **los nombres de columnas y valores del SPEC** (`full_name`, `role: 'super_admin'`, `perm_history`…), y una pequeña demora simulada.
- El modelo (`fromJson` → `toEntity`) convierte a entidades de dominio; el repositorio aplica las reglas (filtros por rol/permisos, errores como `Failure`).
- Las dependencias se arman en `Injector`. Al conectar el backend se crea `<Feature>RemoteDataSource` y se cambia solo en `Injector`.
- La UI nunca tiene datos de prueba escritos en los widgets.
- **Datos compartidos entre features** (panel administrativo): `core/mock/PlatformMockDb` es la "base en memoria" con compañías, usuarios, locales y auditoría (`platform_mock_seed.dart`). Los mocks de `companies`, `platform_users`, `licenses`, `platform_activity`, `platform_settings` y la actividad reciente de `admin_dashboard` leen y escriben ahí, así un cambio en una pantalla se ve en las demás, y cada acción queda en la auditoría (`PlatformMockDb.auditLog`) como lo hará el servidor (R12). Se borra al conectar el backend.
- Exportar la página / API pública de la feature en `lib/features/features.dart`.
- No modificar `feature_template/`: es la plantilla de referencia.
- Las features se nombran según los módulos del SPEC (ej. `auth`, `dashboard`, `verification`, `history`, `customers`, `reports`, `employees`, `locations`, `settings`, `notifications`, `companies`, `licenses`, `platform_activity`). Confirmar el nombre antes de crear una feature nueva.

### Widgets: compartidos vs. de feature
Al crear una pantalla, separar sus piezas en widgets; la página solo compone y define el layout.
- **¿Lo puede usar otra pantalla o feature?** (inputs, botones, logo, tarjetas, pastillas de estado, diálogos genéricos, banners, esqueletos de carga…) → `lib/shared/widgets/<categoría>/app_<nombre>.dart`, prefijo `App`, y exportarlo en `lib/shared/shared.dart`.
- **¿Es exclusivo de esta feature?** → `lib/features/<feature>/presentation/widgets/<feature>_<nombre>.dart`, prefijo con el nombre de la feature (ej. `LoginForm`, `LoginBrandPanel`).
- Antes de crear un widget, revisar si ya existe uno en `lib/shared/widgets/` que sirva o que se pueda extender.
- Si un widget de feature empieza a necesitarse en otra feature, se mueve a `shared/widgets/` (no se duplica).
- Los widgets compartidos no dependen de ninguna feature.

Textos compartidos de valores de dominio (plan y estado de licencia, estado bancario, fechas relativas "Hace 3 min" / "Ayer 12:00"): `AppLabels` (`shared/labels/app_labels.dart`). Enums y entidades usados por varias features (`LicensePlan`, `LicenseStatus`, `BankConnectionStatus`, `PlatformActivityEntity`) viven en `core/entities/`. Tiempo relativo a mitad de frase ("Último acceso hace 3 min"): `AppLabels.relativeTimeInline`.

Widgets compartidos existentes:
| Widget | Archivo | Uso |
| --- | --- | --- |
| `AppLogo` | `shared/widgets/brand/app_logo.dart` | Logo + nombre SINPE VERIFY |
| `AppFieldLabel` | `shared/widgets/inputs/app_field_label.dart` | Etiqueta encima de un campo |
| `AppPasswordField` | `shared/widgets/inputs/app_password_field.dart` | Campo de contraseña con mostrar/ocultar |
| `AppLabeledCheckbox` | `shared/widgets/inputs/app_labeled_checkbox.dart` | Checkbox con texto tocable |
| `AppAdminBadge` | `shared/widgets/brand/app_logo.dart` | Etiqueta "ADMIN" del panel Super Admin (`AppLogo.admin` la incluye; `onLight: true` sobre fondo blanco) |
| `AppAvatar` | `shared/widgets/display/app_avatar.dart` | Avatar circular con iniciales |
| `AppCountBadge` | `shared/widgets/display/app_count_badge.dart` | Contador en pastilla (pendientes, avisos) |
| `AppInlineAlert` | `shared/widgets/feedback/app_inline_alert.dart` | Aviso de error dentro de formularios |
| `AppSkeletonBox` | `shared/widgets/loading/app_skeleton_box.dart` | Bloque con pulso para esqueletos de carga |
| `AppCard` | `shared/widgets/layout/app_card.dart` | Tarjeta blanca con borde y radio 12 (secciones) |
| `AppResponsiveGrid` | `shared/widgets/layout/app_responsive_grid.dart` | Grilla de columnas automáticas por ancho mínimo, filas de igual alto |
| `AppStatCard` | `shared/widgets/display/app_stat_card.dart` | Tarjeta de métrica (neutral / warning / danger), opcionalmente tocable |
| `AppStatusDot` | `shared/widgets/display/app_status_dot.dart` | Punto de color junto a un texto de estado |
| `AppSecondaryButton` | `shared/widgets/buttons/app_secondary_button.dart` | Botón blanco con borde (`small`: 36 px, `destructive`: rojo) |
| `AppLinkButton` | `shared/widgets/buttons/app_link_button.dart` | Botón de texto verde con flecha ("Ver auditoría →") |
| `AppEmptyState` | `shared/widgets/feedback/app_empty_state.dart` | Mensaje de lista vacía |
| `AppLoadError` | `shared/widgets/feedback/app_load_error.dart` | Error al cargar una pantalla con "Reintentar" |
| `AppStatusPill` | `shared/widgets/display/app_status_pill.dart` | Pastilla de estado (success / warning / danger / neutral), ícono opcional |
| `AppBankStatus` | `shared/widgets/display/app_bank_status.dart` | Punto + estado de la conexión bancaria |
| `AppFilterChips` | `shared/widgets/inputs/app_filter_chips.dart` | Filtros de selección única en pastillas ("Todas", "Activas"…) |
| `AppConfirmDialog` | `shared/widgets/feedback/app_confirm_dialog.dart` | Confirmación con consecuencia concreta (`destructive` = botón rojo) |
| `AppToast` | `shared/widgets/feedback/app_toast.dart` | Aviso breve oscuro tras una acción |
| `AppOverflowMenuButton` | `shared/widgets/navigation/app_overflow_menu_button.dart` | Botón "⋯" con acciones secundarias |
| `AppTextField` | `shared/widgets/inputs/app_text_field.dart` | Campo con etiqueta encima (`isRequired` agrega " *", `numeric`, área de texto) |
| `AppDateField` | `shared/widgets/inputs/app_date_field.dart` | Campo de fecha con calendario, integrado a `Form` |
| `AppOptionCard` | `shared/widgets/inputs/app_option_card.dart` | Tarjeta seleccionable con título y descripción |
| `AppStepIndicator` | `shared/widgets/navigation/app_step_indicator.dart` | Pasos de un asistente (actual en verde, anteriores con check) |
| `AppNotice` | `shared/widgets/feedback/app_notice.dart` | Nota informativa con ícono (neutral / warning / success) |
| `AppTabBar` | `shared/widgets/navigation/app_tab_bar.dart` | Pestañas subrayadas con contador opcional; se desplazan en móvil |
| `AppCredentialsPanel` | `shared/widgets/display/app_credentials_panel.dart` | Recuadro con credenciales para entregar (usuario, contraseña temporal) |
| `AppCredentialsDialog` | `shared/widgets/feedback/app_credentials_dialog.dart` | Diálogo con credenciales temporales y "Copiar" (se muestran una vez) |
| `AppSideSheet` | `shared/widgets/layout/app_side_sheet.dart` | Panel lateral derecho para crear/editar (pantalla completa en móvil) |
| `AppSelectField` | `shared/widgets/inputs/app_select_field.dart` | Selector con etiqueta encima, integrado a `Form` |
| `AppListSkeleton` | `shared/widgets/loading/app_list_skeleton.dart` | Esqueleto de carga de una tabla o lista |
| `AppLicensePill` | `shared/widgets/display/app_license_pill.dart` | Estado de una licencia ("Vence en 12 días" en ámbar si toca; `withLabel`: "Licencia activa") |
| `AppAuditLogList` | `shared/widgets/display/app_audit_log_list.dart` | Registros de auditoría (acción, detalle, quién y cuándo) en una tarjeta |
| `AppSwitchTile` / `AppSwitch` | `shared/widgets/inputs/app_switch_tile.dart` | Interruptor del prototipo (44×26) con título y descripción |
| `AppSearchField` | `shared/widgets/inputs/app_search_field.dart` | Buscador de 40 px con lupa y botón para limpiar |
| `AppTopBar` | `shared/widgets/layout/app_top_bar.dart` | Barra superior blanca (64 px, borde inferior) |
| `AppUserMenuButton` | `shared/widgets/navigation/app_user_menu_button.dart` | Avatar + nombre y rol con menú desplegable de perfil |

### Menú lateral (`features/side_menu`)
- Todas las pantallas con sesión van dentro del `ShellRoute` de `SideMenuShellPage`: escritorio = menú completo (248 px), tablet = solo íconos con tooltip, móvil = barra inferior con las opciones `showInBottomNav` (máx. 4) + "Más".
- Panel del comercio: menú claro. Super Admin: menú oscuro con `AppLogo.admin`.
- **Barra superior** (dentro del shell, arriba del contenido): hoy solo el Super Admin, con `SideMenuAdminTopBar` (buscador de compañías → `/admin/companies?q=…` y menú de perfil). En móvil muestra la etiqueta ADMIN, el buscador y solo el avatar.
- **Un solo "Cerrar sesión"** por panel. Si el rol tiene barra superior, el perfil y "Cerrar sesión" van en su menú de perfil y el menú lateral, el riel y la hoja "Más" no los muestran (`showAccount: false`, lo decide `SideMenuShellPage`). Al crear la barra superior del comercio, se aplica lo mismo.
- **El menú es data, no código:** viene del repositorio según el rol (hoy `SideMenuMockDataSource`, mañana la base) como secciones e ítems con `code`, `path`, `badge_count`, `tag`, `bottom_nav`, `required_permission` y `roles`. Un permiso de empleado apagado oculta la opción (y la sección si queda vacía).
- Para agregar una opción: agregarla en el datasource → su texto, texto corto e ícono en `SideMenuLabels` (y en los `.arb`) → su ruta en `AppRouter` (y en `canAccess` si es exclusiva de un rol/permiso).
- Mientras un módulo no exista, su ruta muestra `SideMenuModulePlaceholder`; al crearlo, se reemplaza el `builder` de esa ruta.

### Errores (failures)
Seguir `feature_template/domain/errors/example_failure.dart`:
```dart
sealed class <Feature>Failure implements Exception {
  final String message;
  const <Feature>Failure(this.message);
}
class <Feature>ValidationFailure extends <Feature>Failure { ... }
```
Errores globales en `lib/core/errors/`. Los mensajes de bloqueo de acceso (licencia vencida, compañía suspendida, usuario desactivado, sesión expirada, permiso insuficiente) son **específicos, nunca genéricos**.

### Value objects
Seguir `feature_template/domain/value_objects/example.dart`: constructor privado, `factory` que valida y lanza `FormatException`, `static bool isValid`, `==`/`hashCode` por valor y `toString()` sin datos sensibles.

Value objects compartidos (los usan varias features) en `lib/core/value_objects/`: `AuditAction` (código `entidad.verbo` de `audit_logs`; su texto en `AppLabels.auditAction`), `Username`, `EmailAddress`, `PhoneNumber` (guarda 8 dígitos, muestra `2222-0000`) y `LegalId` (acepta con o sin guiones). Reusarlos en vez de crear otros.

Validaciones definidas en el SPEC:
- Usuario: único, minúsculas, letras, números y punto.
- Contraseña: mínimo 8 caracteres; distinta a la actual / temporal.
- Correo: formato válido.
- Cédula jurídica: `3-101-123456`.
- Número SINPE de local y teléfono de cliente: 8 dígitos (se muestra `8888-2201`).
- Motivo de observación: obligatorio, mínimo 10 caracteres.
- Empleado: al menos un local asignado.

## 7. Diseño

Dirección visual: confianza, simplicidad y cercanía. Tonos suaves, mucho aire, separación con **bordes y espacio en vez de sombras**. Nada de azul bancario oscuro, degradados ni paneles saturados.

### Colores
Todo color se registra en `lib/application/theme/theme.dart` (`AppTheme` como `static const Color`, y en `AppColorScheme` si se usa vía `context.cs`). **Prohibido** usar `Color(0x...)` o `Colors.*` directamente en widgets de features.

Tokens del SPEC, registrados en `AppTheme` y en `context.cs` con el mismo nombre (excepto `surface` → `context.cs.surfaceBase` y `primary` → `context.cs.primaryBase`, para no chocar con `ColorScheme`):

| Token | Uso | Color |
| --- | --- | --- |
| `bg` | Fondo general | `#F7F8F6` |
| `surface` | Tarjetas, tablas, modales | `#FFFFFF` |
| `primary` | Acciones principales, ítem activo | `#426B62` |
| `text` | Texto principal | `#26332F` |
| `textMuted` | Texto secundario, etiquetas | `#87918C` |
| `border` | Bordes y divisores | `#E8ECE9` |
| `brandPanel` | Panel de marca del login (tomado del prototipo, no está en el SPEC) | `#E7EFEC` |
| `successBg` / `successFg` | Verificado | `#DDF3E5` / `#28734C` |
| `pendingBg` / `pendingFg` | Pendiente | `#FFF1CE` / `#7A4E00` |
| `alertBg` / `alertFg` | Observado y errores | `#FCE4E2` / `#A3241A` |
| `neutralBg` / `neutralFg` | Duplicado | `#ECEEF0` / `#46525C` |
| `adminSidebar` | Barra lateral del Super Admin | `#1C2422` |

Las categorías de cliente (Nuevo, Bronce, Plata, Gold, VIP) usan el color que configura cada compañía.

Otros tokens tomados del prototipo: `textSubtle` (texto secundario sobre blanco), `borderStrong` (borde de botones secundarios), `primaryHover`, puntos de estado `successDot` / `warningDot` / `dangerDot` y tarjetas resaltadas `warningSurface`/`warningBorder`, `dangerSurface`/`dangerBorder`.

Colores del menú lateral (tomados del CSS del prototipo, no están en el SPEC): `menu*` para el panel del comercio y `adminSidebar*` / `adminAccent` / `adminLogoBg` para el Super Admin. Ver `theme.dart`.

### Tipografía y componentes
- **Inter** para interfaz y datos; **Manrope** para títulos (paquete `google_fonts`). Escala 28 / 20 / 16 / 14 / 12 px.
- Usar `AppText` o `Theme.of(context).textTheme`; no crear `TextStyle` con fuentes a mano en widgets:
  - `AppText.h1` (28, Manrope) · `h2` (20, Manrope) · `h3` (16, Manrope)
  - `AppText.body1` (16) · `body2` (14) · `caption` (12, muted) · `button` (14, semibold)
- Montos con `AppText.amount(fontSize: …)`: cifras tabulares y semibold, es el dato más visible de cada pago.
- Radios con `AppTheme.radiusSm` (8) / `radiusMd` (10) / `radiusLg` (12). Filas de tabla de 52 a 56 px.
- Tarjetas con `elevation: 0` y borde `border`: el tema ya lo aplica en `CardTheme`; botones principales con `FilledButton`, secundarios con `OutlinedButton`.
- Un solo set de íconos lineales: **Lucide** (paquete `lucide_icons_flutter`, `LucideIcons.<nombre>`). No usar `Icons.*` de Material.
- Estados como pastillas con fondo suave y texto oscuro, siempre con palabra.
- Estados de interacción (hover, presionado, foco) con los colores del tema (`menuHover`, `menuActiveBg`…), nunca los grises por defecto de Material.
- **Prohibido `Colors.transparent` en colores de interacción y fondos que cambian de estado** (`hoverColor`, `highlightColor`, `splashColor`, `focusColor`, `Material.color`, `AnimatedContainer`…). Es negro con opacidad 0: en Flutter web el hover se pinta **negro opaco** y las animaciones pasan por tonos oscuros. Usar el color real del estado (ej. en un ítem activo, `hoverColor` = su mismo fondo) o el mismo color con opacidad 0 (`color.withValues(alpha: 0)`).

### Estados de pantalla obligatorios
Ninguna pantalla se entrega solo en su estado feliz: **carga, vacío, error y confirmación**.
- Carga: esqueletos con la forma real; **nunca** un spinner a pantalla completa.
- Error de conexión: banner persistente arriba con la causa y la acción ("Reconectar").
- Confirmación al verificar: aviso breve con "Deshacer".
- Textos exactos de los estados vacíos: ver tabla "Estados de pantalla obligatorios" del SPEC.

## 8. Diseño responsivo (obligatorio)

**Toda pantalla debe ser 100% responsiva** y adaptarse de la mejor manera a cualquier dispositivo: móvil, tablet y escritorio, en vertical y horizontal.

- Breakpoints únicos en `lib/core/utils/responsive.dart`: **móvil** `< 600`, **tablet** `600–1023`, **escritorio** `≥ 1024`. Usar `Breakpoints.of(width)` dentro de un `LayoutBuilder`, o `context.screenSize` / `context.isMobile` / `context.isDesktop`. No escribir anchos de corte sueltos en los widgets.
- Cada pantalla define explícitamente su layout para los tres tamaños, no solo se encoge. Patrones del SPEC: la bandeja de verificación pasa de dos paneles (escritorio) a pantallas separadas (móvil); los menús laterales se colapsan en móvil.
- Nada de anchos o altos fijos que rompan en pantallas pequeñas: usar `Expanded`, `Flexible`, `Wrap`, `ConstrainedBox(maxWidth: …)` y `SingleChildScrollView`.
- Contenido de lectura y formularios con ancho máximo (ej. 440 px para formularios) y centrado en pantallas grandes.
- Toda pantalla debe poder desplazarse si el alto no alcanza (pantallas bajas, teclado abierto). Usar `SafeArea` donde aplique.
- Tablas densas: en móvil se transforman en listas o tarjetas, o se desplazan horizontalmente dentro de su contenedor; la página nunca se desborda.
  - Patrón de referencia: `CompaniesPage`. Según el ancho del **contenido** (no de la pantalla): tabla completa → tabla con acciones secundarias en "⋯" → tarjetas en grilla.
- Formularios: campos con `AppTextField` en `AppResponsiveGrid(equalHeight: false)` (la altura cambia al mostrar un error). Los inputs del tema miden 44 px con borde `borderStrong`, como `.in` del prototipo.
- El tema fija `VisualDensity.standard`: en escritorio Flutter usaría la compacta y los botones quedarían 8 px más bajos que en el diseño. No cambiarlo por widget.
- Áreas táctiles de al menos 40×40 px en móvil.
- **Sin overflows** (franjas amarillas/negras) en ningún tamaño. Antes de dar una pantalla por terminada, revisarla al menos a 360, 768, 1024 y 1440 px de ancho.

## 9. Formatos

- **Montos:** colones enteros (`int`, nunca `double`), formato `₡24.500` (punto de miles, sin decimales). Centralizar el formateo en un helper de `core/utils`; no formatear a mano en widgets.
- **Fechas:** se guardan en UTC y se muestran en `America/Costa_Rica`.
- Helper: `AppFormatters` (`core/utils/formatters.dart`): `count` (`15.077`), `shortDate` (`4 dic`), `mediumDate` (`12 mar 2026`), `time`, `shortDateTime` (`20 nov 16:00`), `daysUntil` (días calendario de Costa Rica), `isSameCostaRicaDay` y `pattern`. En auditoría, fecha y hora exactas con `AppLabels.dateTime` ("Hoy 10:46", "20 nov 16:00"), no relativas. "Vence en 30 días o menos": `LicenseStatus.expiresSoon(días)`. Patrones de fecha que cambian por idioma van en los `.arb` (ej. `adminDashboardDatePattern`).

## 10. Assets

- Rutas centralizadas en `lib/application/constants/assets.dart` con los helpers `getSvgPath`, `getPngPath`, `getIconPath`, `getImagePath`, `getLottiePath`.
- Carpetas: `assets/svgs`, `assets/pngs`, `assets/icons`, `assets/images`, `assets/lotties` (registradas en `pubspec.yaml`).
- **Prohibido** escribir rutas de assets como strings en widgets.

## 11. Localización (l10n)

- Idiomas: **`es` (principal y plantilla)** y `en` (secundario). Configuración en `l10n.yaml`.
- Español de **Costa Rica con voseo**: "Verificá", "Conectá tu correo", "Iniciá sesión". Frases cortas, verbos al inicio de los botones, sin jerga técnica.
- Todo texto visible va en **ambos** `lib/l10n/app_es.arb` y `lib/l10n/app_en.arb`. Nunca strings hardcodeados en la UI. Los textos que el SPEC define literalmente se copian tal cual en `app_es.arb`.
- Claves en `camelCase`, con prefijo de feature (ej. `loginTitle`, `customersEmptyState`).
- Tras editar los `.arb`, ejecutar `flutter gen-l10n`. **No editar a mano** `app_localizations*.dart`.
- Delegates y locales se toman de `AppLocalizationsSetup`.

## 12. Rutas (go_router)

- Toda la navegación usa **go_router**. Configuración en `lib/application/routes/`:
  - `route_names.dart`: `RouteNames` (nombre) y `RoutePaths` (URL), agrupados por sección.
  - `routes.dart`: `AppRouter.router` y la lista `AppRouter.routes`.
- Para agregar una pantalla: registrar nombre y path en `RouteNames` / `RoutePaths` → agregar su `GoRoute` en `AppRouter.routes` → navegar con `context.goNamed(RouteNames.x)` (o `pushNamed` si debe poder volver atrás).
- **Prohibido** escribir paths como strings en widgets o usar `Navigator.push` con `MaterialPageRoute` para pantallas. `Navigator.pop` solo para cerrar diálogos.
- Paths en `kebab-case` y en inglés (ej. `/login`, `/sinpe-verification`); nombres en `camelCase`.
- Parámetros de ruta para identificadores (`/customers/:customerId`), query params para filtros (`?status=pending`). Toda pantalla debe poder abrirse directamente desde su URL.
- URLs limpias en web (`usePathUrlStrategy()` en `main.dart`): al desplegar, el servidor debe redirigir cualquier ruta a `index.html`.
- Rutas desconocidas redirigen al login (`onException`). No crear una página 404 sin preguntar.
- **Acceso** (`AppRouter._redirect`, escucha `AppSession`): sin sesión → `/login`; con sesión en `/login` o `/` → inicio del rol (`AppRouter.homeFor`); ruta de otro panel o sin permiso → inicio del rol (`AppRouter.canAccess`). Las rutas del Super Admin viven bajo `/admin/...`.
- Pendiente: redirigir a la pantalla de cambio de contraseña cuando `mustChangePassword` sea verdadero (cuando exista esa pantalla).

Rutas existentes (las del menú muestran `SideMenuModulePlaceholder` hasta que exista su módulo):
| Nombre | Path | Pantalla | Acceso |
| --- | --- | --- | --- |
| `login` | `/login` (también `/`) | `LoginPage` | Sin sesión |
| `dashboard` | `/dashboard` | placeholder | Admin, Empleado |
| `sinpeVerification` | `/sinpe-verification` | placeholder | Admin, Empleado |
| `history` | `/history` | placeholder | Admin, Empleado con `perm_history` |
| `customers` | `/customers` | placeholder | Admin, Empleado con `perm_customers` |
| `campaigns` | `/campaigns` | placeholder | Admin |
| `employees` | `/employees` | placeholder | Admin |
| `reports` | `/reports` | placeholder | Admin, Empleado con `perm_reports` |
| `settings` | `/settings` | placeholder | Admin, Empleado |
| `adminDashboard` | `/admin/dashboard` | `AdminDashboardPage` | Super Admin |
| `adminCompanies` | `/admin/companies?status=active\|suspended&q=` | `CompaniesPage` | Super Admin |
| `adminCompanyCreate` | `/admin/companies/new` | `CompanyCreatePage` | Super Admin |
| `adminCompanyDetail` | `/admin/companies/:companyId?tab=summary\|users\|bank_connections\|license\|activity` | `CompanyDetailPage` | Super Admin |
| `adminUsers` | `/admin/users?role=admin\|employee&q=` | `PlatformUsersPage` | Super Admin |
| `adminLicenses` | `/admin/licenses` | `LicensesPage` | Super Admin |
| `adminActivity` | `/admin/activity?action=` | `PlatformActivityPage` | Super Admin |
| `adminSettings` | `/admin/settings` | `PlatformSettingsPage` | Super Admin |

## 13. Barrels / exports

Cada capa tiene su barrel (`application.dart`, `core.dart`, `features.dart`, `shared.dart`, `shared_blocs.dart`). Al crear un archivo público, agregar su `export` al barrel correspondiente.

## 14. Git

- No versionar archivos generados que cambian en cada `flutter pub get` (ya ignorados: `generated_plugin_registrant.*`, `generated_plugins.cmake`, `GeneratedPluginRegistrant.swift`).
- `.env` nunca se versiona; solo `.env.example` con las claves vacías.

## 15. Antes de terminar una tarea

- `flutter analyze` sin errores.
- Si se tocaron `.arb`: `flutter gen-l10n`.
- Si se tocó `pubspec.yaml`: `flutter pub get`.
- Comparar la pantalla contra el prototipo / captura correspondiente.
- Revisar la pantalla en móvil, tablet y escritorio sin overflows (sección 8).
- Si se creó una pantalla: registrada en `RouteNames` / `RoutePaths` / `AppRouter.routes` y en la tabla de rutas (sección 12).

## 16. Pendiente de definir

- Librería de gestión de estado (Riverpod vs Bloc) y, con ella, la carpeta `presentation/blocs/` del template.
- Pantalla de cambio obligatorio de contraseña y su guarda en el router.
- Persistir la sesión al recargar la página (hoy se pierde) y "Recordarme en este equipo".
- Datasources remotos (Supabase) que reemplacen a los mock en `Injector`.
- Mensajes de bloqueo del login (licencia vencida, compañía suspendida, usuario desactivado) con el correo y teléfono de soporte de `platform_settings`, y aplicar `auto_block_on_expiry` y `require_2fa_super_admin` en el ingreso.
- Limpieza del código heredado del proyecto anterior (`features/auth`, `features/app_shell`, `core/shared`, `core/enums`, `core/network`, endpoints de `application/constants`).
