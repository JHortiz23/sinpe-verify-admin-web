# SINPE VERIFY · Especificación funcional y modelo de datos

Nov 24, 2026 · @Julio

## Propósito de este documento

Este documento es la fuente de verdad para construir SINPE VERIFY: describe qué hace la app, qué puede hacer cada rol y cómo se modelan los datos. Está escrito para que Claude lo use como especificación al construir la app por fases, siguiendo las instrucciones que se le den en cada paso.

Reglas para quien construya con este documento:

1. **No inventar funcionalidades.** Si algo no está aquí, se pregunta antes de construirlo. En particular, nunca se crea una pantalla, botón o API para registrar clientes a mano.
2. **Respetar las reglas de negocio de la sección 3** por encima de cualquier conveniencia técnica. Son las que hacen que el producto sea confiable.
3. **Construir por fases** (sección 15). Cada fase termina con sus criterios de aceptación cumplidos antes de pasar a la siguiente.
4. **Usar el prototipo como referencia visual y de comportamiento**, no como código a copiar: [prototipo funcional](https://claude.ai/artifact/XrZJMfncV3VG7kE5rpgLww).
5. **Idioma de la interfaz:** español de Costa Rica con voseo ("Verificá", "Conectá tu correo"). Montos en colones con formato ₡25.000 (punto de miles, sin decimales).
6. **Ante una ambigüedad**, elegir la opción más segura para el comercio (no aceptar un pago dudoso, no exponer datos) y anotarla como pregunta abierta en la sección 17.

## Resumen del producto

SINPE VERIFY es una plataforma SaaS multiempresa para comercios costarricenses que confirma los pagos SINPE Móvil con la notificación del banco, nunca con la captura del comprador. Además, construye sola la base de clientes del comercio a partir de esos pagos.

**Problema que resuelve.** En caja, el cliente muestra una captura de "ya le pasé" y el empleado no tiene forma rápida de saber si el dinero entró. Las capturas falsas y los pagos duplicados generan pérdidas.

**Cómo lo resuelve.**

- Cada local del comercio conecta el correo donde su banco envía las notificaciones de SINPE.
- La plataforma lee esas notificaciones, registra cada pago como **Pendiente** y lo muestra en tiempo real.
- El empleado busca el monto, ve el sello "Notificación bancaria recibida" y toca **Verificar**. Meta: menos de 10 segundos.
- Cada teléfono nuevo que paga se convierte automáticamente en cliente, con categoría y estadísticas calculadas de sus pagos.

**Propuesta de valor** (para login y estados vacíos): *Verificación de pagos y gestión inteligente de clientes. Automatizá la verificación de tus SINPES, evitá comprobantes falsos y conocé mejor a tus clientes.*

**Dos aplicaciones hermanas, mismo sistema de diseño:**

| Aplicación | Quién la usa | Diferenciador visual |
| --- | --- | --- |
| Panel del comercio | Administradores y empleados de cada compañía | Menú lateral claro, acento verde #426B62 |
| Panel administrativo (SINPE VERIFY ADMIN) | Equipo interno de SINPE VERIFY (Super Admin) | Menú lateral oscuro #1C2422 y etiqueta ADMIN |

## Reglas de negocio fundamentales

Estas reglas no se negocian en la implementación: cada una debe cumplirse en la base de datos o en la capa de servicios, no solo en la interfaz.

**R1 · Los clientes se registran solos.** Ningún usuario (Super Admin, Administrador ni Empleado) puede crear, importar ni fusionar clientes. La base de clientes se construye únicamente a partir de los SINPES recibidos:

1. Entra un SINPE: llega la notificación bancaria al correo conectado de un local.
2. El sistema lee el teléfono del remitente.
3. Si el teléfono **no existe** en la compañía, crea el cliente con nombre y teléfono del SINPE y categoría inicial "Nuevo". La transacción queda marcada como `es_cliente_nuevo`.
4. Si **ya existe**, no crea ni sobrescribe nada del cliente: solo vincula la transacción.
5. Las estadísticas del cliente (total gastado, cantidad de compras, primera y última compra, categoría automática) se calculan de sus transacciones verificadas; nunca se capturan a mano.

**R2 · Nombre y teléfono del cliente son de solo lectura.** Se muestran con la etiqueta "Dato tomado del SINPE". Lo único editable de un cliente: notas internas, categoría manual (solo Administrador) y consentimiento para promociones.

**R3 · La verificación se basa en la notificación del banco.** Un pago solo existe en el sistema si llegó su notificación bancaria. Ningún elemento de la interfaz sugiere que una captura del comprador sirva para verificar.

**R4 · Cuatro estados de transacción**, siempre con color + texto + ícono:

| Estado | Significado | Quién lo asigna |
| --- | --- | --- |
| Pendiente | Recibida, sin revisar | Sistema, al ingresar |
| Verificado | Un usuario confirmó el pago | Empleado o Administrador |
| Observado | Hay una inconsistencia; lleva motivo obligatorio | Empleado o Administrador |
| Duplicado | La referencia ya estaba registrada en la compañía | Sistema, al ingresar |

**R5 · Montos en colones enteros.** Se guardan como entero (sin decimales) y se muestran como ₡25.000.

**R6 · Multi­empresa con aislamiento total.** Cada compañía solo ve sus datos. El Super Admin ve métricas agregadas de cada compañía, nunca datos personales de los clientes de los comercios.

**R7 · Locales.** Una compañía puede tener varios locales. Cada local tiene su propio número SINPE Móvil y su propio correo bancario conectado. Cada transacción pertenece a un local. Los clientes son de la compañía, no del local: si alguien le paga a dos locales, es un solo cliente.

**R8 · Visibilidad por local.** El Administrador ve todos los locales. El Empleado solo ve y verifica los pagos de los locales que tiene asignados.

**R9 · Licencias.** Cada compañía tiene una licencia con tipo, vencimiento, límite de usuarios activos y límite de locales. Si la compañía está suspendida o la licencia está vencida o cancelada, ningún usuario de esa compañía puede ingresar.

**R10 · No hay registro público.** Las compañías y su administrador inicial los crea el Super Admin. Las contraseñas temporales obligan a cambiarse en el primer ingreso.

**R11 · Cambio de correo bancario seguro.** El correo anterior de un local sigue activo hasta que la prueba del nuevo funcione. Nunca queda un local sin monitoreo por un cambio a medias.

**R12 · Todo queda auditado.** Verificaciones, observaciones, cambios de configuración, gestión de usuarios y acciones del Super Admin quedan registradas con actor, fecha y hora.

**Fuera de alcance en esta versión:** fusión de clientes que pagan desde dos números distintos (hoy quedan como dos clientes).

## Actores y roles

Hay tres roles con acceso a la app y un actor sin acceso, el cliente final, que solo existe como registro.

| Actor | Quién es | Alcance | Ingresa a |
| --- | --- | --- | --- |
| Super Admin | Equipo interno de SINPE VERIFY | Toda la plataforma, solo métricas agregadas de cada compañía | Panel administrativo |
| Administrador | Dueño o encargado del comercio | Su compañía completa, todos sus locales | Panel del comercio |
| Empleado | Cajero o personal de tienda | Los locales que tiene asignados | Panel del comercio |
| Cliente final | Persona que paga por SINPE | No ingresa; se registra solo con su primer pago | — |

**Matriz de permisos.** Lo que un rol no puede hacer se oculta; lo que puede ver pero no cambiar se muestra en solo lectura con un candado discreto.

| Función | Super Admin | Administrador | Empleado |
| --- | --- | --- | --- |
| Panel administrativo | Sí | No | No |
| Dashboard y verificación de SINPES | No (solo métricas) | Sí, todos los locales | Sí, sus locales |
| Marcar como observada | No | Sí | Sí |
| Resolver una observada (verificar o rechazar) | No | Sí | No (la ve en espera) |
| Historial y reportes | No | Sí | Según permiso |
| Ver clientes y perfiles | No | Sí | Según permiso |
| Crear o registrar clientes | Nadie: es automático | Nadie: es automático | Nadie: es automático |
| Notas internas en clientes y transacciones | No | Sí | Según permiso |
| Categoría manual de cliente | No | Sí | No |
| Consentimiento de promociones | No | Sí | Sí |
| Empleados y permisos | Sí (todas las compañías) | Sí (su compañía) | No |
| Locales: crear y editar | No | Sí | No |
| Cambiar o conectar correo bancario de un local | No | Sí | Solo ve el estado |
| Configuración del negocio, categorías y avisos | No | Sí | No |
| Seguridad personal (contraseña, sesiones) | Sí | Sí | Sí |
| Marketing (fase 2) | No | Sí | No |
| Compañías, licencias y auditoría de plataforma | Sí | No | No |

**Permisos configurables por empleado.** El Administrador puede activar o desactivar para cada empleado: *Historial*, *Reportes*, *Ver clientes* y *Notas internas*. Por defecto, todos activos. Un permiso apagado oculta la sección del menú y bloquea su API.

**Reglas de acceso al ingresar**, en este orden: usuario y contraseña válidos → usuario activo → compañía activa → licencia activa → si la contraseña es temporal, pantalla obligatoria de cambio → entra. Cada bloqueo muestra su mensaje propio, nunca un error genérico.

## Funcionalidades del Empleado

El Empleado está en caja atendiendo gente: su trabajo principal es confirmar en segundos si un pago entró de verdad. Todo lo que ve se limita a los locales que tiene asignados.

**Acceso y sesión**

- Iniciar sesión con usuario y contraseña; "¿Olvidaste tu contraseña?" explica que el Administrador la restablece.
- Cambiar la contraseña temporal en el primer ingreso (mínimo 8 caracteres, distinta a la temporal).
- Cambiar su contraseña, ver y cerrar sus sesiones abiertas y ver su actividad reciente.
- Si tiene más de un local asignado: selector "Mis locales" / un local en la barra superior.

**Dashboard**

- Cuatro tarjetas: SINPES recibidos hoy (cantidad y monto), Pendientes de verificar (destacada si hay), Verificados hoy, Clientes registrados (+N nuevos hoy).
- Bloque "Requieren atención": pendientes y observados con botón **Verificar** sin salir del dashboard.
- Últimas transacciones, actividad reciente y dos gráficos discretos (ingresos 7 días; recibidos vs verificados).
- Tiempo real: al entrar un SINPE aparece la fila con una animación sutil, se actualizan las tarjetas y sale un aviso ("Nuevo SINPE · ₡15.000 · María Rodríguez (Plata)").

**Verificación SINPE (pantalla central)**

- Bandeja de dos paneles: lista a la izquierda, detalle a la derecha (en móvil, pantallas separadas).
- Pestañas con contador: Pendientes, Verificados, Observados, Duplicados, Todos.
- Búsqueda rápida por monto, nombre, teléfono o referencia. Escribir "12500" encuentra ₡12.500 en un toque.
- Filtros: fecha (hoy, 7 días, 30 días), cliente nuevo o recurrente, rango de monto.
- Detalle: monto grande, remitente, teléfono, referencia con botón copiar, banco de origen, local que lo recibió, fecha y hora.
- Sello de autenticidad: "Notificación bancaria recibida del correo conectado · 10:35:12".
- Acciones: **Verificar** (primaria, grande) con aviso de confirmación y opción **Deshacer** por unos segundos; **Marcar como observada** (motivo obligatorio, mínimo 10 caracteres, con motivos rápidos); ver otras transferencias del remitente.
- Cliente vinculado: mini ficha (categoría, compras, total gastado, última compra) y enlace al perfil. Si el cliente se creó con este pago: "Cliente registrado automáticamente con este pago".
- Historial de verificación de la transacción y notas internas (si tiene el permiso).
- Sin resultado: "No hay ningún SINPE de ₡12.500 en los últimos 30 minutos" + aviso de no entregar el producto basándose en la captura.
- Observadas: el Empleado ve que están en espera del Administrador; no puede resolverlas.

**Historial** (si tiene permiso)

- Tabla densa de pagos con búsqueda, filtros (fecha, estado, cliente nuevo o recurrente), selección múltiple, exportar e imprimir.
- Fila de totales del filtro activo (cantidad y monto).

**Reportes** (si tiene permiso)

- Asistente de tres pasos: período → filtros (estado, cliente, local) → vista previa del PDF → descargar o imprimir.

**Clientes** (si tiene permiso)

- Directorio y perfil en lectura. Puede agregar notas internas (si tiene permiso) y registrar o retirar el consentimiento de promociones. No puede cambiar la categoría.

**Configuración**

- Locales y bancos: ve en solo lectura el estado del correo bancario de sus locales.
- Seguridad personal.

**Avisos**

- Campana con avisos operativos (pagos) y comerciales (clientes) de sus locales; marcar como leídos; tocar un aviso lleva al pago o al cliente.
- Banner persistente si el correo de uno de sus locales falla: "Pedile al administrador que conecte el correo".

## Funcionalidades del Administrador del comercio

El Administrador tiene todo lo del Empleado, sin restricciones de permisos, sobre todos los locales de su compañía. Además gestiona locales, equipo, configuración y reportes.

**Vista por local**

- Selector en la barra superior: "Todos los locales" o un local específico. Dashboard, verificación, historial y reportes se filtran por la selección.
- En "Todos los locales", el dashboard muestra una tarjeta por local: recibido hoy, pendientes y estado de su correo bancario. Tocar la tarjeta selecciona ese local.
- Cada pago indica en qué local se recibió.

**Verificación con resolución**

- Todo lo del Empleado, más resolver las observadas: **Verificar de todas formas** o **Rechazar el pago** (con confirmación). La resolución queda en el historial de la transacción y la saca de "Requieren atención".

**Locales y bancos** (Configuración)

- Ver cada local: nombre, dirección, número SINPE Móvil, banco, correo conectado, estado y última sincronización.
- Agregar local (respeta el límite de locales de la licencia) y editar nombre, dirección y número SINPE.
- Por local: **Conectar correo**, **Cambiar correo**, **Probar conexión**, **Reconectar** si falló, y ver sus pagos.
- Flujo de cambio de correo seguro: elegir proveedor (Gmail o Microsoft 365) y correo → autorizar con OAuth (solo lectura) → prueba con progreso → solo si funciona se desactiva el anterior → confirmación final.

**Equipo (empleados)**

- Lista: nombre, correo, usuario, rol, locales asignados, estado y último acceso.
- Crear o editar en panel lateral: nombre, correo, usuario (sugerido del nombre), rol (Empleado o Administrador) y locales donde trabaja (obligatorio para Empleado). Al crear se genera una contraseña temporal que se muestra una sola vez para entregarla.
- Restablecer contraseña (nueva temporal), desactivar y reactivar (con confirmación). No puede desactivarse a sí mismo. Respeta el límite de usuarios activos de la licencia.
- Permisos por empleado con interruptores: Historial, Reportes, Ver clientes, Notas internas.
- Auditoría filtrable por persona y acción.

**Clientes**

- Directorio: nombre, teléfono, categoría, compras, total gastado, última compra y fecha de registro automático. Filtros por categoría, frecuencia y volumen. Resumen: total de clientes, nuevos este mes y distribución por categoría. **Sin botón de crear cliente.**
- Perfil: datos del SINPE en solo lectura, registro automático (fecha y SINPE de origen), métricas (total gastado, compras, ticket promedio, primera y última compra), progreso a la siguiente categoría ("Faltan ₡120.000 para Gold"), historial de pagos con el local de cada uno, notas internas, consentimiento de promociones y **categoría manual** (queda marcada "Asignada manualmente" y se puede volver a automática).

**Reportes**

- Asistente: período (hoy, semana, mes, rango) → filtros (estado, cliente, local) → vista previa → descargar PDF o imprimir.
- El PDF incluye logo y nombre del negocio, razón social y cédula jurídica, local y su número SINPE (o "Todos los locales"), período, fecha de generación, cantidad de transacciones, total recibido, totales por estado y la tabla de pagos.
- Lista de reportes recientes.

**Configuración**

- Información del negocio: nombre comercial, razón social, cédula jurídica, logo, teléfono, correo y dirección.
- Categorías de clientes: por categoría, monto mínimo acumulado, compras mínimas y color; vista previa de cuántos clientes caen en cada una antes de guardar. Al guardar se recalculan las categorías automáticas.
- Avisos: qué alertas recibir y por qué canal (en la app, correo, sonido).
- Seguridad: cambio de contraseña, sesiones activas (cerrar una o todas las demás), actividad personal.

**Marketing (fase 2, visible con etiqueta "Próximamente")**

- Resumen: clientes con WhatsApp, con consentimiento, campañas, entregados, leídos; segmentos por categoría.
- Crear campaña: nombre → audiencia (categoría, actividad, monto) → plantilla aprobada de WhatsApp e imagen, con vista previa en burbuja → enviar ahora o programar. Siempre muestra cuántos clientes de la audiencia tienen consentimiento y el aviso de baja ("Respondé BAJA"). Solo se envía a clientes con consentimiento.

## Funcionalidades del Super Admin

El Super Admin opera la plataforma desde un panel separado, más denso y orientado a gestión. Nunca ve datos personales de los clientes de los comercios: solo métricas agregadas.

**Dashboard de plataforma**

- Compañías registradas, activas y suspendidas; usuarios activos; transacciones procesadas; compañías nuevas del mes; licencias por vencer en 30 días; compañías activas con conexión bancaria caída.
- "Requieren seguimiento": licencias por vencer o vencidas y conexiones caídas, con acceso directo a la compañía.
- Actividad reciente de la plataforma.

**Compañías**

- Listado: nombre, identificador único (ej. SV-0142), estado, licencia, vencimiento, usuarios, estado de conexión bancaria (peor estado entre sus locales configurados) y última actividad. Buscar por nombre o ID y filtrar por estado.
- Acciones: ver, editar, suspender o reactivar, revocar accesos.
- **Crear compañía** (asistente de 3 pasos): datos del negocio (nombre comercial, razón social, cédula jurídica con formato 3-101-123456, teléfono, correo, dirección) → licencia (tipo, inicio, vencimiento, usuarios y locales permitidos) → administrador inicial (nombre, correo, usuario). Pantalla final con credenciales temporales para entregar manualmente y aviso de cambio en el primer ingreso. Se crea un local "Local principal" sin correo conectado.
- **Detalle de compañía** con pestañas: Resumen (transacciones y clientes en números agregados, usuarios activos, locales, última actividad), Usuarios, Conexiones bancarias (un renglón por local con correo, banco y estado), Licencia y Actividad.

**Usuarios**

- Administradores y empleados de todas las compañías en dos pestañas.
- Crear (nombre, correo, usuario, compañía, rol), editar y reasignar compañía, restablecer contraseña, desactivar o activar, revocar sesiones.

**Licencias**

- Tabla ordenada por vencimiento con estado (Activa, Suspendida, Vencida, Cancelada), fechas, días restantes, límites de usuarios y locales. Las que vencen en 30 días o menos se resaltan.
- Renovar 12 meses, editar tipo, vencimiento y límites, cancelar.

**Actividad (auditoría de plataforma)**

- Registro filtrable por acción: compañía creada, usuario creado, acceso revocado, contraseña restablecida, licencia modificada, compañía suspendida, entre otras; con actor, fecha y hora.

**Configuración de plataforma**

- Correo y teléfono de soporte (aparecen en los mensajes de bloqueo del login), días de aviso antes del vencimiento, bloqueo automático al vencer, aviso a administradores de comercio, verificación en dos pasos para Super Admin.

**Acciones destructivas.** Suspender compañía, revocar accesos y cancelar licencia siempre piden confirmación con la consecuencia concreta: "Los 6 usuarios de Panadería La Esquina perderán acceso de inmediato".

## El cliente final

El cliente final nunca ingresa a la app: existe como registro que nace con su primer SINPE a la compañía y crece con cada pago verificado.

**Qué datos tiene**

| Dato | Origen | ¿Editable? |
| --- | --- | --- |
| Nombre | Notificación del primer SINPE | No ("Dato tomado del SINPE") |
| Teléfono | Notificación del primer SINPE; identifica al cliente dentro de la compañía | No |
| Fecha y SINPE de registro | Sistema, al crearlo | No |
| Total gastado, compras, ticket promedio, primera y última compra | Calculado de sus transacciones verificadas | No |
| Categoría automática | Calculada con las reglas de categorías de la compañía | No |
| Categoría manual | Administrador | Sí, solo Administrador |
| Consentimiento de promociones (con fecha y quién lo registró) | Administrador o Empleado | Sí |
| Notas internas | Administrador o Empleado con permiso | Sí (se agregan, no se editan las de otros) |

**Categorías.** Cada compañía tiene cinco categorías configurables. Valores por defecto:

| Categoría | Monto mínimo acumulado | Compras mínimas | Color por defecto |
| --- | --- | --- | --- |
| Nuevo | ₡0 | 0 | Verde grisáceo |
| Bronce | ₡10.000 | 2 | Bronce |
| Plata | ₡150.000 | 5 | Gris |
| Gold | ₡300.000 | 10 | Dorado |
| VIP | ₡1.000.000 | 30 | Violeta |

Regla de cálculo: la categoría automática es la de mayor monto mínimo que el cliente cumple en **monto acumulado y cantidad de compras a la vez**, contando solo transacciones verificadas. Si el Administrador asigna una categoría manual, esa prevalece y deja de cambiar sola hasta que se vuelva a automática.

**Cambios de categoría.** Cuando un pago verificado hace subir de categoría a un cliente (sin categoría manual), se genera el aviso comercial "Juan Pérez alcanzó la categoría Gold".

**Privacidad.** Los datos del cliente final solo los ven usuarios de su compañía. El Super Admin solo ve conteos. Exportar clientes queda auditado.

## Locales y conexión bancaria

Un local es un punto de venta de la compañía con su propio número SINPE Móvil y su propio correo bancario; toda transacción entra por un local.

**Datos del local:** nombre (único dentro de la compañía), dirección, número SINPE Móvil (8 dígitos, se muestra 8888-2201) y estado activo. Una compañía nueva nace con "Local principal". La cantidad de locales está limitada por la licencia.

**Conexión bancaria del local.** Cada local tiene como máximo una conexión activa; las anteriores se conservan como historial.

| Estado | Significado | Qué ve el usuario |
| --- | --- | --- |
| Conectada | Leyendo notificaciones con normalidad | Punto verde, "Última sincronización hace 2 min" |
| Sin conectar | El local no tiene correo | Aviso "Conectá tu correo" (Admin) o "Pedile al administrador" (Empleado) |
| Autorización vencida | El token OAuth dejó de ser válido | Banner persistente con "Reconectar" |
| Desconectada | El correo se desconectó | Banner persistente con "Reconectar" |
| Error de sincronización | Fallos temporales al leer | Banner ámbar "Reintentamos cada minuto" |

Con varios locales, el banner nombra el local afectado ("Escazú: todavía no hay un correo bancario conectado") y el estado general muestra "2 de 3 locales conectados".

**Proveedores.** Gmail (Google Workspace) y Microsoft 365 mediante OAuth con permisos de **solo lectura**. La app solo procesa correos de remitentes bancarios reconocidos (BAC Credomatic, BCR, Banco Nacional, Banco Popular, ampliable).

**Qué se extrae de cada notificación:** monto, nombre del remitente, teléfono del remitente, referencia, banco de origen, fecha y hora. Si un correo bancario no se puede leer, se guarda con error de lectura para revisión técnica y no crea transacción.

**Cambio de correo (flujo seguro).** Elegir proveedor y correo → autorizar → prueba (conectar, leer bandeja, encontrar una notificación de prueba) → si la prueba falla, el correo anterior sigue activo y no cambia nada → si funciona, se activa el nuevo y se desactiva el anterior → confirmación, auditoría y aviso.

## Flujos clave

Cada flujo se construye de punta a punta y se prueba como tal; el Flujo A es el más importante del producto.

**Flujo A · Verificar un pago en caja (meta: menos de 10 segundos)**

1. El comprador dice "ya le pasé ₡12.500" y muestra una captura.
2. El empleado ve el aviso del SINPE entrante o escribe "12500" en Verificación.
3. Encuentra la transacción con el sello "Notificación bancaria recibida".
4. Toca **Verificar**; aparece el aviso de confirmación con **Deshacer** durante 7 segundos.
5. Si no aparece ninguna notificación: "No hay ningún SINPE de ₡12.500 en los últimos 30 minutos" + aviso de no entregar el producto basándose en la captura.

**Flujo B · Primer pago de un cliente nuevo**

1. Ingresa un SINPE de un teléfono desconocido para la compañía.
2. El sistema crea el cliente con nombre y teléfono del SINPE, categoría Nuevo.
3. La transacción aparece con el distintivo "Cliente nuevo" y llega el aviso "Nuevo cliente registrado automáticamente".
4. Si el monto es inusualmente alto para un primer pago (umbral sugerido: ₡30.000 o 4× el ticket promedio), se marca la alerta de riesgo.
5. El empleado verifica normalmente; desde el detalle puede abrir el perfil y agregar una nota.

**Flujo C · Pago de un cliente existente**

1. Ingresa un SINPE de un teléfono ya registrado.
2. No se crea ni modifica el cliente; la transacción se vincula.
3. La fila muestra nombre y categoría (ej. Gold).
4. Al verificarse, si sube de categoría: aviso "Juan Pérez alcanzó la categoría Gold".

**Flujo D · Transferencia sospechosa**

1. El sistema detecta una referencia repetida en la compañía y la marca Duplicado, enlazada al pago original; o el empleado ve una inconsistencia.
2. El empleado la marca Observada con motivo; queda registrado quién y cuándo.
3. El Administrador la ve en "Requieren atención" y la resuelve: verificar de todas formas o rechazar.

**Flujo E · Cambio de correo bancario de un local (Administrador)**

1. Configuración → Locales y bancos → local → Cambiar correo.
2. Autoriza el nuevo correo (OAuth de Gmail o Microsoft).
3. Prueba de conexión con indicador de progreso.
4. Solo si la prueba funciona, se desactiva el correo anterior; confirmación final.

**Flujo F · Generar el reporte del mes**

1. Reportes → período "Este mes" → filtro "Solo verificadas" y local.
2. Vista previa del PDF → Descargar o Imprimir; queda en reportes recientes y en la auditoría.

**Flujo G · Alta de un comercio (Super Admin)**

1. Crear compañía → datos → licencia → administrador inicial.
2. Pantalla final con credenciales temporales y aviso de cambio en el primer ingreso.
3. El administrador ingresa, cambia la contraseña y ve el comercio vacío con el aviso para conectar el correo del "Local principal".

**Flujo H · Abrir un nuevo local (Administrador)**

1. Configuración → Locales y bancos → Agregar local (si la licencia lo permite).
2. Nombre, dirección y número SINPE del local.
3. Conectar su correo bancario (Flujo E en modo "conectar").
4. Asignar empleados al local desde Equipo.

## Estados de pantalla, avisos y validaciones

Ninguna pantalla se entrega solo en su estado feliz: cada pantalla principal necesita carga, vacío, error y confirmación.

**Estados de pantalla obligatorios**

| Tipo | Casos | Texto o comportamiento |
| --- | --- | --- |
| Vacío | Sin SINPES hoy | "Todavía no has recibido SINPES hoy. Te avisaremos apenas entre uno." |
| Vacío positivo | Sin pendientes | "Todo verificado" |
| Vacío | Sin clientes | "Tus clientes aparecerán aquí automáticamente cuando recibás tu primer SINPE" (sin botón de crear) |
| Vacío | Local sin correo | Administrador: "Conectá tu correo". Empleado: "Pedile al administrador que conecte el correo" |
| Carga | Toda lista o ficha | Esqueletos con la forma real; nunca un spinner a pantalla completa |
| Error de conexión | Correo desconectado, autorización vencida, error de sincronización, sin internet | Banner persistente arriba con la causa y la acción ("Reconectar") |
| Confirmación | Verificar, reporte generado, cambio de correo | Aviso breve; al verificar, con "Deshacer" |
| Modal | Marcar observada, cambiar correo, desactivar empleado, suspender compañía, cerrar otras sesiones, cancelar licencia | Explica la consecuencia; acción destructiva en rojo |
| Alerta de riesgo | Posible duplicado (muestra el original al lado), cliente nuevo con monto alto | Nota ámbar o gris en el detalle |
| Acceso | Licencia vencida, compañía suspendida, sesión expirada, permiso insuficiente, usuario desactivado | Mensaje específico, nunca genérico |

**Avisos (notificaciones en la app)**

| Grupo | Tipo | Ejemplo |
| --- | --- | --- |
| Operativo | Nuevo SINPE | "Nuevo SINPE · ₡15.000 · María Rodríguez (Plata) · San Pedro" |
| Operativo | Pendiente sin verificar más de 10 min | "3 pagos esperan verificación" |
| Operativo | Transferencia observada | "Transferencia observada · ₡6.300 · Sofía Castro" |
| Operativo | Posible duplicado | "Posible duplicado · ₡18.750 · referencia repetida" |
| Operativo | Problema de conexión o correo desconectado | "Correo bancario desconectado · Curridabat" |
| Operativo | Reporte generado | "Reporte generado · Noviembre 2026" |
| Comercial | Nuevo cliente registrado automáticamente | "Carlos Jiménez · ₡12.500" |
| Comercial | Cliente alcanzó Gold o VIP | "Daniela Vargas alcanzó la categoría Gold" |

Cada usuario elige por tipo de aviso los canales: en la app, correo y sonido. Un Empleado solo recibe avisos de sus locales.

**Validaciones**

- Usuario: único en toda la plataforma, minúsculas, letras, números y punto.
- Contraseña: mínimo 8 caracteres; la nueva debe ser distinta a la actual o a la temporal.
- Correo: formato válido.
- Cédula jurídica: formato 3-101-123456.
- Número SINPE de local: 8 dígitos.
- Motivo de observación: obligatorio, mínimo 10 caracteres.
- Empleado: al menos un local asignado.
- Límites de licencia: usuarios activos y locales; al superarlos, mensaje con el límite y cómo ampliarlo.
- Vencimiento de licencia posterior al inicio y en el futuro al crearla.

**Sesiones.** Expiran por inactividad (sugerido: 12 horas para Empleado, 8 horas para Administrador y Super Admin) y se pueden revocar desde Seguridad o desde el panel administrativo.

## Modelo de datos: entidades y campos

El modelo es relacional (PostgreSQL recomendado) con 19 entidades del MVP y 3 de la fase 2. Convenciones: nombres de tablas y columnas en inglés y snake\_case; `id` UUID; `created_at` y `updated_at` en todas las tablas (timestamptz, UTC; se muestran en hora de Costa Rica); montos en `bigint` de colones enteros; nada de negocio se borra físicamente.

### 1. companies · compañías (comercios)

| Campo | Tipo | Notas |
| --- | --- | --- |
| id | uuid PK |  |
| code | text único | Identificador visible, ej. SV-0142 |
| trade\_name | text | Nombre comercial |
| legal\_name | text | Razón social |
| legal\_id | text único | Cédula jurídica 3-101-123456 |
| phone, email, address | text | Opcionales |
| logo\_url | text | Para el PDF |
| status | enum `active`, `suspended` | Suspendida bloquea el ingreso |
| suspended\_reason | text | Opcional |
| last\_activity\_at | timestamptz | Para el panel admin |

### 2. licenses · licencias

| Campo | Tipo | Notas |
| --- | --- | --- |
| id | uuid PK |  |
| company\_id | uuid FK → companies | Una licencia vigente por compañía; las anteriores quedan de historial |
| plan | enum `basic`, `pro`, `enterprise` | Básica, Pro, Empresa |
| status | enum `active`, `suspended`, `expired`, `cancelled` |  |
| starts\_on, expires\_on | date |  |
| max\_users | int | Usuarios activos permitidos |
| max\_locations | int | Locales permitidos |
| is\_current | boolean | Único verdadero por compañía |

### 3. locations · locales

| Campo | Tipo | Notas |
| --- | --- | --- |
| id | uuid PK |  |
| company\_id | uuid FK → companies |  |
| name | text | Único por compañía |
| address | text |  |
| sinpe\_number | text | 8 dígitos, número SINPE Móvil del local |
| is\_active | boolean |  |

### 4. bank\_connections · correos bancarios por local

| Campo | Tipo | Notas |
| --- | --- | --- |
| id | uuid PK |  |
| location\_id | uuid FK → locations |  |
| provider | enum `gmail`, `microsoft` |  |
| email | text | Correo que recibe las notificaciones |
| bank | enum `bac`, `bcr`, `bn`, `popular`, `other` | Banco del local |
| status | enum `connected`, `expired`, `disconnected`, `sync_error` | "Sin conectar" = el local no tiene conexión activa |
| oauth\_secret\_ref | text | Referencia al token cifrado en el gestor de secretos; nunca el token en claro |
| last\_sync\_at | timestamptz |  |
| last\_error | text |  |
| connected\_by | uuid FK → users |  |
| connected\_at, deactivated\_at | timestamptz | `deactivated_at` nulo = conexión activa |

### 5. users · usuarios

| Campo | Tipo | Notas |
| --- | --- | --- |
| id | uuid PK |  |
| company\_id | uuid FK → companies, nulo | Nulo solo para Super Admin |
| role | enum `super_admin`, `admin`, `employee` |  |
| full\_name, email | text |  |
| username | text único global | Minúsculas |
| password\_hash | text | Argon2 o bcrypt |
| must\_change\_password | boolean | Verdadero tras crear o restablecer |
| status | enum `active`, `inactive` |  |
| perm\_history, perm\_reports, perm\_customers, perm\_notes | boolean, por defecto verdadero | Solo aplican a Empleado |
| last\_login\_at | timestamptz |  |

### 6. user\_locations · locales asignados a empleados

| Campo | Tipo | Notas |
| --- | --- | --- |
| user\_id | uuid FK → users | PK compuesta |
| location\_id | uuid FK → locations | Mismo `company_id` que el usuario |

### 7. sessions · sesiones

| Campo | Tipo | Notas |
| --- | --- | --- |
| id | uuid PK |  |
| user\_id | uuid FK → users |  |
| device, ip, approx\_location | text | "Chrome · Windows", "San José, CR" |
| last\_seen\_at, expires\_at, revoked\_at | timestamptz |  |

### 8. bank\_emails · notificaciones bancarias recibidas (crudo)

| Campo | Tipo | Notas |
| --- | --- | --- |
| id | uuid PK |  |
| bank\_connection\_id | uuid FK → bank\_connections |  |
| location\_id, company\_id | uuid FK | Desnormalizados para consultas |
| provider\_message\_id | text | Único por conexión: evita procesar dos veces el mismo correo |
| received\_at | timestamptz |  |
| sender, subject | text |  |
| raw\_ref | text | Ubicación del correo crudo en almacenamiento privado |
| parse\_status | enum `parsed`, `failed`, `ignored` |  |
| parse\_error | text |  |

### 9. customers · clientes (se crean solos)

| Campo | Tipo | Notas |
| --- | --- | --- |
| id | uuid PK |  |
| company\_id | uuid FK → companies |  |
| phone | text | Único por compañía; normalizado a 8 dígitos |
| name | text | Del primer SINPE; solo lectura |
| registered\_at | timestamptz |  |
| origin\_transaction\_id | uuid FK → transactions | SINPE que lo creó |
| manual\_category\_id | uuid FK → customer\_categories, nulo | Solo Administrador |
| auto\_category\_id | uuid FK → customer\_categories | Calculada |
| total\_spent | bigint | Caché calculada de verificadas |
| purchase\_count | int | Caché |
| first\_purchase\_at, last\_purchase\_at | timestamptz | Caché |
| promo\_consent | boolean |  |
| promo\_consent\_at | timestamptz |  |
| promo\_consent\_by | uuid FK → users |  |

### 10. transactions · pagos SINPE

| Campo | Tipo | Notas |
| --- | --- | --- |
| id | uuid PK |  |
| company\_id | uuid FK → companies |  |
| location\_id | uuid FK → locations | Local que lo recibió |
| customer\_id | uuid FK → customers |  |
| bank\_email\_id | uuid FK → bank\_emails | Prueba de autenticidad |
| amount | bigint | Colones enteros, mayor que 0 |
| reference | text | Referencia bancaria |
| sender\_name, sender\_phone | text | Tal como vinieron |
| origin\_bank | text | Banco del remitente |
| paid\_at | timestamptz | Fecha y hora de la notificación |
| status | enum `pending`, `verified`, `observed`, `duplicate` |  |
| is\_new\_customer | boolean | Este pago creó al cliente |
| risk\_flag | boolean | Cliente nuevo con monto inusual |
| duplicate\_of\_id | uuid FK → transactions, nulo | Pago original |
| verified\_by, verified\_at | uuid FK → users, timestamptz |  |
| observed\_by, observed\_at, observation\_reason | uuid, timestamptz, text | Motivo obligatorio |
| resolution | enum `accepted`, `rejected`, nulo | Resolución del Administrador |
| resolved\_by, resolved\_at | uuid, timestamptz |  |

### 11. transaction\_events · historial de verificación

| Campo | Tipo | Notas |
| --- | --- | --- |
| id | uuid PK |  |
| transaction\_id | uuid FK → transactions |  |
| actor\_user\_id | uuid FK → users, nulo | Nulo = Sistema |
| type | enum `received`, `customer_created`, `duplicate_detected`, `verified`, `verification_undone`, `observed`, `resolved` |  |
| detail | jsonb | Estado anterior y nuevo, motivo |

### 12. notes · notas internas

| Campo | Tipo | Notas |
| --- | --- | --- |
| id | uuid PK |  |
| company\_id | uuid FK |  |
| customer\_id | uuid FK, nulo | Exactamente uno de los dos |
| transaction\_id | uuid FK, nulo | Exactamente uno de los dos |
| author\_id | uuid FK → users |  |
| body | text | No se editan notas de otros |

### 13. customer\_categories · categorías por compañía

| Campo | Tipo | Notas |
| --- | --- | --- |
| id | uuid PK |  |
| company\_id | uuid FK |  |
| name | text | Nuevo, Bronce, Plata, Gold, VIP |
| sort\_order | int |  |
| min\_total | bigint | Monto mínimo acumulado |
| min\_purchases | int | Compras mínimas |
| color | text | Token de color de la paleta |
| is\_base | boolean | Verdadero solo para Nuevo |

### 14. notifications · avisos en la app

| Campo | Tipo | Notas |
| --- | --- | --- |
| id | uuid PK |  |
| company\_id | uuid FK, nulo | Nulo = aviso de plataforma |
| user\_id | uuid FK → users | Destinatario (una fila por usuario) |
| location\_id | uuid FK, nulo | Para filtrar por local |
| group | enum `operational`, `commercial` |  |
| type | text | `new_sinpe`, `pending_10min`, `observed`, `duplicate`, `bank_issue`, `report_ready`, `new_customer`, `category_up` |
| title, body | text |  |
| target\_type, target\_id | text, uuid | Adonde lleva al tocarlo |
| read\_at | timestamptz |  |

### 15. notification\_preferences · avisos por usuario

| Campo | Tipo | Notas |
| --- | --- | --- |
| user\_id | uuid FK | PK compuesta con `type` |
| type | text | Mismo catálogo que notifications |
| in\_app, email, sound | boolean |  |

### 16. reports · reportes generados

| Campo | Tipo | Notas |
| --- | --- | --- |
| id | uuid PK |  |
| company\_id | uuid FK |  |
| location\_id | uuid FK, nulo | Nulo = todos los locales |
| generated\_by | uuid FK → users |  |
| period\_from, period\_to | date |  |
| status\_filter | text | Todos, verificadas, pendientes, observadas |
| customer\_filter | text | Opcional |
| tx\_count | int |  |
| total\_amount | bigint |  |
| file\_url | text | PDF en almacenamiento privado |

### 17. audit\_logs · auditoría

| Campo | Tipo | Notas |
| --- | --- | --- |
| id | uuid PK |  |
| scope | enum `company`, `platform` |  |
| company\_id | uuid FK, nulo | Nulo en plataforma |
| actor\_user\_id | uuid FK, nulo | Nulo = Sistema |
| action | text | `tx.verified`, `user.created`, `location.created`, `bank.changed`, `company.suspended`… |
| entity\_type, entity\_id | text, uuid |  |
| detail | jsonb |  |
| ip | text |  |

### 18. platform\_settings · configuración de plataforma

| Campo | Tipo | Notas |
| --- | --- | --- |
| key | text PK | `support_email`, `support_phone`, `expiry_warning_days`, `auto_block_on_expiry`, `notify_company_admins`, `require_2fa_super_admin` |
| value | jsonb |  |

### 19. bank\_parsers · reglas de lectura por banco

| Campo | Tipo | Notas |
| --- | --- | --- |
| id | uuid PK |  |
| bank | enum |  |
| sender\_pattern | text | Remitentes válidos |
| version | int | Para cambios de formato del banco |
| is\_active | boolean |  |

### Fase 2 · marketing

| Entidad | Campos principales |
| --- | --- |
| whatsapp\_templates | id, company\_id, name, body (con variables {nombre}, {negocio}, {categoria}), approval\_status, provider\_template\_id |
| campaigns | id, company\_id, name, audience\_filter (jsonb: categorías, actividad, monto), template\_id, image\_url, status (`draft`, `scheduled`, `sent`), scheduled\_at, sent\_at, created\_by |
| campaign\_recipients | campaign\_id, customer\_id, status (`queued`, `sent`, `delivered`, `read`, `failed`, `opted_out`), updated\_at. Solo se insertan clientes con `promo_consent` verdadero |

## Relaciones, índices y reglas de integridad

```mermaid
erDiagram
  companies ||--o{ licenses : tiene
  companies ||--o{ locations : tiene
  companies ||--o{ users : tiene
  companies ||--o{ customers : tiene
  companies ||--o{ customer_categories : define
  locations }o--o{ users : "N:M via user_locations"
  locations ||--o{ bank_connections : conecta
  bank_connections ||--o{ bank_emails : recibe
  bank_emails ||--o| transactions : produce
  locations ||--o{ transactions : recibe
  customers ||--o{ transactions : paga
  customer_categories ||--o{ customers : clasifica
  transactions ||--o{ transaction_events : historial
  transactions ||--o{ notes : notas
  customers ||--o{ notes : notas
  users ||--o{ notifications : recibe
  companies ||--o{ reports : genera
  companies ||--o{ audit_logs : registra
```

La compañía es la raíz de todo. Un pago siempre se puede rastrear hasta el correo bancario que lo probó, la conexión de ese correo y el local que lo recibió.

### Relaciones

| Padre | Hijo | Cardinalidad | Nota |
| --- | --- | --- | --- |
| companies | licenses | 1:N | Solo una con `is_current` |
| companies | locations | 1:N |  |
| companies | users | 1:N | Super Admin sin compañía |
| locations | users | N:M | Vía `user_locations`, solo empleados |
| locations | bank\_connections | 1:N | Solo una activa; las demás son historial |
| bank\_connections | bank\_emails | 1:N |  |
| bank\_emails | transactions | 1:0..1 | Un correo produce como máximo un pago |
| locations | transactions | 1:N | Local que recibió el pago |
| customers | transactions | 1:N |  |
| customer\_categories | customers | 1:N | Dos vínculos: automático y manual |
| transactions | transaction\_events | 1:N |  |
| transactions | transactions | 1:N | `duplicate_of_id` apunta al original |
| customers, transactions | notes | 1:N | Exactamente un padre por nota |
| users | notifications, notification\_preferences, sessions | 1:N |  |
| companies | reports, audit\_logs | 1:N |  |

### Restricciones únicas

| Tabla | Restricción |
| --- | --- |
| companies | `code` único; `legal_id` único |
| users | `lower(username)` único en toda la plataforma |
| locations | (`company_id`, `lower(name)`) único |
| licenses | (`company_id`) único donde `is_current` |
| bank\_connections | (`location_id`) único donde `deactivated_at` es nulo |
| bank\_emails | (`bank_connection_id`, `provider_message_id`) único |
| transactions | (`bank_email_id`) único |
| customers | (`company_id`, `phone`) único |
| customer\_categories | (`company_id`, `name`) único; (`company_id`) único donde `is_base` |

### Índices de consulta

- `transactions (company_id, location_id, paid_at desc)` para el panel por local.
- `transactions (company_id, status, paid_at desc)` para pendientes y observadas.
- `transactions (company_id, reference)` sin unicidad, para detectar duplicados.
- `transactions (customer_id, paid_at desc)` para el detalle del cliente.
- `customers (company_id, last_purchase_at desc)` y `customers (company_id, auto_category_id)`.
- Búsqueda por nombre y teléfono con índice trigram (`pg_trgm`) en `customers` y `transactions`.
- `notifications (user_id, read_at, created_at desc)`.
- `audit_logs (company_id, created_at desc)`.

### Reglas de integridad

1. **Aislamiento por compañía.** Toda tabla de negocio lleva `company_id` y toda consulta filtra por él. Se aplica con Row Level Security en la base, no solo en la app. El Super Admin entra por endpoints de plataforma, y cada acceso suyo queda en `audit_logs`.
2. **Alcance del Empleado.** Solo ve pagos cuyo `location_id` esté en sus `user_locations`. También se aplica con RLS.
3. **Coherencia entre tablas.** Un pago, su local, su cliente y su correo pertenecen a la misma compañía; lo mismo para `user_locations`. Se garantiza con llaves foráneas compuestas (`company_id`, `id`) o con un trigger.
4. **Estados del pago.** Transiciones válidas: `pending` → `verified`; `pending` → `observed`; `verified` → `pending` solo como "Deshacer" inmediato del mismo usuario; `observed` → resuelto por el Administrador (`accepted` deja el pago verificado, `rejected` lo deja observado y cerrado). `duplicate` lo asigna solo el sistema. Cualquier otra transición se rechaza en el servidor.
5. **Verificación concurrente.** Se verifica con `UPDATE … WHERE status = 'pending'`. Si dos personas tocan el mismo pago, la segunda recibe "Ya lo verificó {nombre}" y nada se duplica.
6. **Rastro completo.** Cada cambio de estado escribe `transaction_events` y `audit_logs` en la misma transacción de base de datos.
7. **Cliente automático.** Al guardar un pago se hace *upsert* del cliente por (`company_id`, `phone`) en la misma transacción. El nombre del primer pago nunca se sobrescribe.
8. **Estadísticas del cliente.** `total_spent`, `purchase_count`, fechas y `auto_category_id` se recalculan cuando un pago entra o sale del estado `verified`. Solo cuentan pagos verificados.
9. **Duplicados.** Si llega un pago con la misma referencia bancaria que otro de la compañía, se guarda con `status = duplicate` y `duplicate_of_id`. Nunca se descarta en silencio.
10. **Límites de licencia.** Al crear o reactivar usuarios y locales, el servidor cuenta los activos contra `max_users` y `max_locations` dentro de la misma transacción.
11. **Sin borrado físico.** Usuarios pasan a `inactive`, locales a `is_active = false`, conexiones bancarias reciben `deactivated_at`. Clientes y pagos no se borran.
12. **Validaciones en base.** `amount > 0`; `phone` y `sinpe_number` con 8 dígitos; `notes` con exactamente un padre; `user_locations` solo para usuarios con rol `employee`.
13. **Tiempo.** Todo se guarda en UTC y se muestra en `America/Costa_Rica`. Los períodos de reportes se cortan a medianoche de Costa Rica.
14. **Secretos.** Los tokens OAuth viven cifrados en el gestor de secretos; el cliente web nunca los recibe.

## Arquitectura técnica sugerida

```mermaid
flowchart LR
  subgraph Fuera de la app
    B[Banco del local] --> C[Correo del local<br/>Gmail u Outlook, solo lectura]
  end
  subgraph Backend Supabase
    I[Ingesta<br/>push + sondeo, guarda crudo] --> L[Lector por banco] --> DB[(PostgreSQL con RLS)]
    T[Tareas programadas]
  end
  subgraph Usuarios
    APP[App Flutter Web]
    AV[Avisos]
  end
  C --> I
  DB <--> APP
  T --> AV
```

Nadie digita pagos: el sistema lee el correo del banco, lo convierte en un pago y lo empuja en tiempo real a las pantallas del local correcto. Es una sugerencia; si se cambia una pieza, las reglas de integridad y el modelo de datos se mantienen.

### Stack

| Capa | Elección | Por qué |
| --- | --- | --- |
| Frontend | Flutter Web, Riverpod, go\_router | Lo pide el brief; un solo código para web y móvil después |
| Base de datos | PostgreSQL (Supabase) | Relacional, RLS nativo, `pg_trgm`, `pg_cron` |
| Autenticación | Supabase Auth + hook de claims | `role`, `company_id` y locales en el JWT |
| Tiempo real | Supabase Realtime | Pagos nuevos sin recargar |
| Lógica de servidor | Edge Functions (TypeScript) y funciones SQL | Cambios de estado, ingesta, reportes |
| Archivos | Supabase Storage privado | Correos crudos, PDFs, logos |
| Secretos | Supabase Vault | Tokens OAuth cifrados |
| Correo saliente | Proveedor transaccional (Resend o SendGrid) | Avisos por correo y contraseñas temporales |
| Monitoreo | Sentry + logs de funciones | Errores de lectura de bancos |

**Usuario sin correo.** Se ingresa con usuario, no con correo. Opción recomendada: Supabase Auth con un correo interno derivado (`{usuario}@u.sinpeverify.internal`) que el usuario nunca ve. `must_change_password` se revisa en cada ingreso y bloquea todo hasta cambiarla.

### Ingesta de pagos, paso a paso

1. El Administrador conecta el correo del local por OAuth con permiso de solo lectura (`gmail.readonly` o `Mail.Read`). El token se guarda en Vault y se crea la fila en `bank_connections`.
2. Se registra la suscripción de avisos del proveedor: Gmail `users.watch` con Pub/Sub, o suscripciones de Microsoft Graph. Una tarea programada las renueva antes de que venzan.
3. Al llegar un correo, la función de ingesta descarta remitentes que no estén en `bank_parsers`, revisa `provider_message_id` para no repetir, y guarda el crudo en `bank_emails`.
4. El lector del banco extrae monto, referencia, nombre y teléfono del remitente, banco de origen y fecha. Si falla, `parse_status = failed` y se avisa al Administrador con un aviso `bank_issue`.
5. En una sola transacción: *upsert* del cliente, inserción del pago, revisión de duplicados, marca de riesgo, eventos, auditoría y avisos para los usuarios que ven ese local.
6. Realtime publica el pago y la pantalla del local lo muestra con su sonido, si está activo.
7. Un sondeo cada pocos minutos cubre avisos push perdidos. Si el token vence, la conexión pasa a `expired` y el local muestra "Reconectá el correo".

### Operaciones del servidor

Toda escritura importante pasa por una función del servidor, nunca por un `update` directo desde la app.

| Operación | Quién | Qué valida |
| --- | --- | --- |
| `verify_transaction` / `undo_verification` | Empleado, Admin | Local asignado, estado `pending`, deshacer solo propio e inmediato |
| `observe_transaction` | Empleado, Admin | Motivo obligatorio |
| `resolve_observation` | Admin | Estado `observed` |
| `add_note` | Según permiso | Un solo padre |
| `set_customer_category`, `set_promo_consent` | Admin | Categoría de la misma compañía |
| `create_user`, `update_user`, `reset_password`, `set_user_status` | Admin | Límite de licencia, locales de la compañía |
| `create_location`, `update_location` | Admin | Límite de licencia, nombre único |
| `bank_oauth_start`, `bank_oauth_callback`, `disconnect_bank` | Admin | Una conexión activa por local |
| `generate_report` | Admin, Empleado con permiso | Locales visibles para quien lo pide |
| `update_categories`, `update_business_profile` | Admin | Umbrales crecientes |
| `create_company`, `update_license`, `suspend_company`, `reactivate_company` | Super Admin | Auditoría de plataforma |

### Tareas programadas

| Tarea | Frecuencia | Efecto |
| --- | --- | --- |
| Pagos pendientes | Cada minuto | Aviso `pending_10min` a pagos con más de 10 minutos sin verificar |
| Salud de conexiones | Cada 15 minutos | Renueva suscripciones; marca `expired` o `sync_error` |
| Sondeo de respaldo | Cada 5 minutos | Busca correos que el push no trajo |
| Licencias | Diario, 6:00 a. m. Costa Rica | Aviso de vencimiento; bloqueo si `auto_block_on_expiry` |
| Limpieza de sesiones | Diario | Cierra sesiones vencidas |

### Ambientes

Tres ambientes: desarrollo, pruebas y producción, cada uno con su propio proyecto de base de datos. Las migraciones viven en el repositorio. El ambiente de desarrollo carga datos semilla equivalentes al prototipo: Panadería La Esquina con locales San Pedro, Curridabat y Escazú, las demás compañías de muestra, usuarios de prueba con los tres roles, y correos bancarios de ejemplo para probar los lectores sin tocar un banco real.

## Plan de construcción por fases

Cada fase deja algo que se puede probar de punta a punta. No se empieza la siguiente sin cumplir los criterios de aceptación de la anterior.

| Fase | Alcance | Criterios de aceptación |
| --- | --- | --- |
| 0 · Fundaciones | Repositorio, proyecto Flutter Web con tokens de color y tipografía, ambientes de base de datos, migraciones de las 19 tablas, políticas RLS, datos semilla | Las migraciones corren desde cero sin errores. Pruebas automáticas de RLS: un usuario de la compañía A no lee nada de la B; un Empleado no lee pagos de locales no asignados |
| 1 · Ingreso y roles | Ingreso con usuario y contraseña, cambio obligatorio de contraseña, sesiones, rutas por rol, bloqueo por compañía suspendida o licencia vencida | Los usuarios semilla de los tres roles entran y ven solo su menú. Un usuario con `must_change_password` no puede salir de esa pantalla. Cerrar sesión revoca la sesión en base |
| 2 · Super Admin | Compañías, licencias, Administrador inicial con contraseña temporal, suspensión y reactivación, configuración y auditoría de plataforma | Crear una compañía deja su Administrador listo para entrar. Suspenderla bloquea el ingreso de todos sus usuarios. Cada acción aparece en auditoría |
| 3 · Administración del comercio | Locales, usuarios con locales y permisos, perfil del negocio, categorías, preferencias de avisos | No se puede pasar de `max_users` ni de `max_locations`. Un Empleado recién asignado a un local ve sus pagos al volver a entrar |
| 4 · Ingesta bancaria | OAuth de Gmail y Microsoft, suscripciones y sondeo, lector de BAC primero y luego BCR, BN y Popular, endpoint de ingesta simulada solo en desarrollo | Los correos de muestra producen pagos con monto, referencia y teléfono correctos. El mismo correo dos veces crea un solo pago. Una referencia repetida queda como `duplicate`. Un correo ilegible genera aviso `bank_issue`. El cliente se crea solo en el primer pago |
| 5 · Verificación | Panel del Empleado por local, tiempo real, verificar, deshacer, observar, notas, detalle, búsqueda y filtros, sonido | Un pago simulado aparece en menos de 5 segundos sin recargar. Dos navegadores verificando el mismo pago: uno gana y el otro ve quién lo hizo. Aviso a los 10 minutos de pendiente |
| 6 · Clientes | Lista, detalle, historial de compras, categoría automática y manual, consentimiento promocional, notas | La categoría sube sola al cruzar un umbral y genera aviso `category_up`. Una categoría manual prevalece. Solo cuentan pagos verificados |
| 7 · Panel y reportes | Panel del Administrador por local y consolidado, resolución de observados, reportes PDF con filtros, historial de reportes | Los totales del panel cuadran con una consulta directa a la base. El PDF respeta filtros, local y zona horaria de Costa Rica |
| 8 · Pulido | Todos los estados de pantalla, mensajes de error, accesibilidad, rendimiento, pruebas de punta a punta de los flujos A a H | Cada flujo A–H pasa en una prueba automática. Contraste AA. Sin errores en consola |
| 9 · Piloto | Monitoreo, respaldos, dominio, un comercio real con un local | Una semana de pagos reales sin pérdidas ni duplicados no detectados |
| Fase 2 · Marketing | Plantillas de WhatsApp, campañas por segmento, destinatarios y métricas | Solo reciben mensajes clientes con consentimiento. Retirar el consentimiento los excluye de inmediato |

### Cómo trabajar con este documento

1. Una fase por sesión de trabajo. Al empezar, se lee esta especificación completa y la fase indicada.
2. Primero la base de datos (migración y RLS), después las funciones del servidor, al final la pantalla.
3. Nombres de tablas, columnas y estados exactamente como en "Modelo de datos". Si algo falta, se propone el cambio en vez de inventarlo.
4. Cada criterio de aceptación se convierte en una prueba automática antes de dar la fase por terminada.
5. Si una instrucción nueva contradice este documento, se señala la contradicción y se pregunta antes de construir.
6. Al cerrar cada fase se actualiza este documento con lo que cambió.

## Guía de diseño y referencia al prototipo

El prototipo navegable es la referencia visual y de comportamiento. Cuando este documento y el prototipo difieran, manda este documento.

- Prototipo navegable: [SINPE VERIFY · Prototipo](https://claude.ai/artifact/XrZJMfncV3VG7kE5rpgLww)
- Proyecto de diseño: [SINPE VERIFY · Diseño](https://claude.ai/artifact/4pu6SGYjVDVGa1DhNRWzsz)

### Dirección visual

Confianza, simplicidad y cercanía. Nada de azul bancario oscuro, degradados ni paneles saturados. Tonos suaves, mucho aire, separación con bordes y espacio en vez de sombras.

### Colores

| Token | Uso | Color |
| --- | --- | --- |
| `bg` | Fondo general | #F7F8F6 |
| `surface` | Tarjetas, tablas, modales | #FFFFFF |
| `primary` | Acciones principales, ítem activo | #426B62 |
| `text` | Texto principal | #26332F |
| `text-muted` | Texto secundario, etiquetas | #87918C |
| `border` | Bordes y divisores | #E8ECE9 |
| `success-bg` / `success-fg` | Verificado | #DDF3E5 / #28734C |
| `pending-bg` / `pending-fg` | Pendiente | #FFF1CE / #7A4E00 |
| `alert-bg` / `alert-fg` | Observado y errores | #FCE4E2 / #A3241A |
| `neutral-bg` / `neutral-fg` | Duplicado | #ECEEF0 / #46525C |
| `admin-sidebar` | Barra lateral del Super Admin | #1C2422 |

### Tipografía y componentes

- Inter para interfaz y datos; Manrope para títulos. Escala 28 / 20 / 16 / 14 / 12 px.
- Montos con cifras tabulares y peso semibold: el monto es el dato más visible de cada pago. Formato `₡24.500`, sin decimales.
- Radios de 8 a 12 px. Filas de tabla de 52 a 56 px. Un solo set de íconos lineales (Lucide).
- Estados como pastillas con fondo suave y texto oscuro, siempre con palabra, nunca solo color.
- Categorías de cliente como distintivos con el color que configuró la compañía.
- El panel del Super Admin usa el mismo sistema con barra lateral oscura y etiqueta "ADMIN" junto al logo, para que nunca se confunda con el panel del comercio.

### Lenguaje

Español de Costa Rica con voseo: "Verificá", "Conectá su correo", "Tus clientes aparecerán aquí automáticamente cuando recibás tu primer SINPE". Frases cortas, verbos al inicio de los botones, sin jerga técnica frente al usuario.

### Usuarios de prueba del prototipo

El prototipo trae usuarios de demostración de los tres roles, accesibles desde el botón de demo. Los datos semilla del ambiente de desarrollo deben reproducir esas mismas compañías, locales, usuarios y pagos, para comparar la app real contra el prototipo pantalla por pantalla.

## Preguntas abiertas

Decisiones pendientes del producto. Mientras no se respondan, se construye con el supuesto indicado y se deja fácil de cambiar.

| # | Pregunta | Supuesto actual |
| --- | --- | --- |
| 1 | ¿Los clientes son de la compañía o de cada local? | De la compañía: un mismo teléfono que compra en dos locales es un solo cliente, con historial filtrable por local |
| 2 | Si un cliente paga desde otro número, ¿se fusiona? | No en el MVP: queda como cliente distinto, sin herramienta de fusión |
| 3 | ¿Qué define un duplicado además de la referencia bancaria? | Solo la referencia repetida dentro de la compañía |
| 4 | ¿Cuál es el monto "inusual" que marca riesgo en un cliente nuevo? | Configurable por compañía en `platform_settings` o en el perfil del negocio; valor inicial a definir |
| 5 | ¿Cuánto tiempo dura "Deshacer" una verificación? | Mientras se muestra el aviso de confirmación, unos segundos |
| 6 | ¿Qué límites tiene cada plan (Básica, Pro, Empresa)? | Se guardan por licencia (`max_users`, `max_locations`); valores comerciales a definir |
| 7 | ¿Qué bancos entran en el lanzamiento? | BAC primero; BCR, BN y Popular después. Se necesitan correos reales de muestra de cada banco |
| 8 | ¿Cuánto tiempo se guardan los correos crudos? | 12 meses, después se borra el crudo y queda el pago |
| 9 | ¿Doble factor para Administradores del comercio? | Obligatorio solo para Super Admin en el MVP |
| 10 | Cumplimiento de la Ley 8968 de protección de datos de Costa Rica | Registrar consentimiento con fecha y autor; revisar con asesoría legal antes del piloto |
| 11 | Proveedor de WhatsApp para la fase 2 | WhatsApp Business Platform oficial, a decidir el intermediario |

Cuando una pregunta se responda, se actualiza su fila y la sección afectada de este documento.
