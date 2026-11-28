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

- **Solo frontend, sin backend.** No hay conexión a base de datos, Supabase, API ni repositorios concretos. No agregar `data/`, datasources, clientes HTTP ni inyección de dependencias a menos que se pida explícitamente.
- Esto se aparta del orden del SPEC ("migración → funciones del servidor → pantallas"): aquí se construye primero la UI. Al conectar el backend se retomará el orden del SPEC.
- **Gestión de estado: pendiente de decidir** (el SPEC sugiere Riverpod; `feature_template` usa Bloc). No introducir ninguna librería de estado hasta que se decida; preguntar si una tarea lo requiere.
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
│   ├── routes/       # routes.dart, route_names.dart (RouteNames / RoutePaths)
│   ├── theme/        # theme.dart (AppTheme, AppColorScheme, AppText), context_extensions.dart
│   └── application.dart  # barrel
├── core/             # Transversal sin UI de feature: enums, errors, utils, states, network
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
- La capa `data/` (datasources, models, repositories impl) se agregará al conectar el backend — **no crearla todavía**.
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

Widgets compartidos existentes:
| Widget | Archivo | Uso |
| --- | --- | --- |
| `AppLogo` | `shared/widgets/brand/app_logo.dart` | Logo + nombre SINPE VERIFY |
| `AppFieldLabel` | `shared/widgets/inputs/app_field_label.dart` | Etiqueta encima de un campo |
| `AppPasswordField` | `shared/widgets/inputs/app_password_field.dart` | Campo de contraseña con mostrar/ocultar |
| `AppLabeledCheckbox` | `shared/widgets/inputs/app_labeled_checkbox.dart` | Checkbox con texto tocable |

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
- Áreas táctiles de al menos 40×40 px en móvil.
- **Sin overflows** (franjas amarillas/negras) en ningún tamaño. Antes de dar una pantalla por terminada, revisarla al menos a 360, 768, 1024 y 1440 px de ancho.

## 9. Formatos

- **Montos:** colones enteros (`int`, nunca `double`), formato `₡24.500` (punto de miles, sin decimales). Centralizar el formateo en un helper de `core/utils`; no formatear a mano en widgets.
- **Fechas:** se guardan en UTC y se muestran en `America/Costa_Rica`.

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
- Pendiente: `redirect` global con las reglas de acceso del SPEC (sin sesión → login; `must_change_password` → cambio de contraseña; cada rol solo entra a sus rutas) y `ShellRoute` para los menús laterales de cada panel.

Rutas existentes:
| Nombre | Path | Pantalla |
| --- | --- | --- |
| `login` | `/login` (también `/`) | `LoginPage` |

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
- Rutas por rol, guardas de acceso y `ShellRoute` de cada panel (ver sección 12).
- Inyección de dependencias y capa de datos (Supabase) cuando se conecte el backend.
- Limpieza del código heredado del proyecto anterior (`features/auth`, `features/app_shell`, `core/shared`, `injector.dart`, `routes.dart`, endpoints).
