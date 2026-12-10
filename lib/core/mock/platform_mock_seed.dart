/// Datos iniciales de [PlatformMockDb]: compañías de prueba (tomadas del
/// prototipo) con todo lo que la base guardaría: licencia, usuarios, locales,
/// métricas y auditoría.
///
/// Las fechas se calculan respecto a [nowUtc] para que "vence en 12 días",
/// "Hace 3 min" o "Ayer 12:00" se vean reales cualquier día.
List<Map<String, dynamic>> platformMockSeed(DateTime nowUtc) {
  const crOffset = Duration(hours: 6); // Costa Rica: UTC-6
  final crNow = nowUtc.subtract(crOffset);
  final crMidnightUtc = DateTime.utc(
    crNow.year,
    crNow.month,
    crNow.day,
  ).add(crOffset);

  /// Día de hoy +[days] a las 23:59 de Costa Rica.
  String inDays(int days) => crMidnightUtc
      .add(Duration(days: days, hours: 23, minutes: 59))
      .toIso8601String();

  /// Hace [daysAgo] días, a la hora de Costa Rica indicada.
  String at(int daysAgo, int hour, int minute) => crMidnightUtc
      .subtract(Duration(days: daysAgo))
      .add(Duration(hours: hour, minutes: minute))
      .toIso8601String();

  String minutesAgo(int minutes) =>
      nowUtc.subtract(Duration(minutes: minutes)).toIso8601String();

  Map<String, dynamic> user(
    String id,
    String name,
    String username,
    String role,
    String? lastAccess, {
    bool active = true,
  }) => {
    'id': id,
    'full_name': name,
    'username': username,
    'role': role,
    'status': active ? 'active' : 'inactive',
    'must_change_password': false,
    'last_access_at': lastAccess,
  };

  Map<String, dynamic> location(
    String id,
    String name, {
    String? sinpe,
    String? email,
    String? bank,
    String status = 'not_connected',
    String? lastSync,
  }) => {
    'id': id,
    'name': name,
    'sinpe_number': sinpe,
    'bank_email': email,
    'bank_name': bank,
    'bank_status': status,
    'last_sync_at': lastSync,
  };

  Map<String, dynamic> audit(
    String id,
    String action,
    List<String> detail,
    String createdAt, {
    String? actor = 'Marcela Vega',
  }) => {
    'id': id,
    'action': action,
    'actor_name': actor,
    'detail': detail,
    'created_at': createdAt,
  };

  final companies = <Map<String, dynamic>>[
    {
      'id': 'co-01',
      'code': 'SV-0142',
      'name': 'Panadería La Esquina',
      'legal_id': '3-101-142001',
      'status': 'active',
      'created_at': at(252, 9, 0),
      'license_plan': 'pro',
      'license_status': 'active',
      'license_starts_at': at(252, 0, 0),
      'license_ends_at': inDays(113),
      'max_users': 8,
      'max_locations': 3,
      'transactions_total': 4210,
      'customers_total': 860,
      'last_activity_at': minutesAgo(3),
      'users': [
        user('u-03', 'Rocío Sánchez', 'rocio', 'admin', at(1, 18, 20)),
        user('u-01', 'Ana Mora', 'ana', 'employee', minutesAgo(3)),
        user('u-02', 'Diego Rojas', 'diego', 'employee', at(0, 7, 30)),
        user(
          'u-04',
          'Kevin Araya',
          'kevin',
          'employee',
          at(49, 16, 0),
          active: false,
        ),
      ],
      'locations': [
        location(
          'l-01',
          'San Pedro',
          sinpe: '88882201',
          email: 'pagos@panaderialaesquina.cr',
          bank: 'BAC Credomatic',
          status: 'connected',
          lastSync: minutesAgo(2),
        ),
        location(
          'l-02',
          'Curridabat',
          sinpe: '88882202',
          email: 'curridabat@panaderialaesquina.cr',
          bank: 'BCR',
          status: 'connected',
          lastSync: minutesAgo(1),
        ),
        location('l-03', 'Escazú', sinpe: '88882203'),
      ],
      'activity': [
        audit('a-01', 'company.created', [
          'Panadería La Esquina',
        ], at(252, 9, 0)),
        audit('a-02', 'user.created', [
          'Rocío Sánchez',
          'Panadería La Esquina',
        ], at(252, 9, 2)),
      ],
    },
    {
      'id': 'co-02',
      'code': 'SV-0157',
      'name': 'Soda El Rinconcito',
      'legal_id': '3-101-157002',
      'status': 'active',
      'created_at': at(100, 10, 15),
      'license_plan': 'basic',
      'license_status': 'active',
      'license_starts_at': at(100, 0, 0),
      'license_ends_at': inDays(259),
      'max_users': 3,
      'max_locations': 1,
      'transactions_total': 1037,
      'customers_total': 295,
      'last_activity_at': at(1, 17, 25),
      'users': [
        user('u-06', 'Lucía Campos', 'lucia', 'admin', at(1, 20, 11)),
        user('u-07', 'Pedro Alfaro', 'pedro', 'employee', at(1, 17, 25)),
      ],
      'locations': [
        location(
          'l-04',
          'Local principal',
          sinpe: '88883101',
          email: 'cobros@sodaelrinconcito.cr',
          bank: 'BCR',
          status: 'connected',
          lastSync: minutesAgo(5),
        ),
      ],
      'activity': [
        audit('a-03', 'company.created', [
          'Soda El Rinconcito',
        ], at(100, 10, 15)),
      ],
    },
    {
      'id': 'co-03',
      'code': 'SV-0098',
      'name': 'Ferretería Los Pinos',
      'legal_id': '3-101-098003',
      'status': 'suspended',
      'created_at': at(300, 8, 40),
      'license_plan': 'pro',
      'license_status': 'active',
      'license_starts_at': at(300, 0, 0),
      'license_ends_at': inDays(65),
      'max_users': 6,
      'max_locations': 2,
      'transactions_total': 1840,
      'customers_total': 412,
      'last_activity_at': at(28, 15, 40),
      'users': [user('u-08', 'Mario Salas', 'mario', 'admin', at(28, 15, 40))],
      'locations': [
        location(
          'l-05',
          'Local principal',
          sinpe: '88884401',
          email: 'pagos@ferreterialospinos.cr',
          bank: 'BCR',
          status: 'disconnected',
          lastSync: at(28, 15, 0),
        ),
        location(
          'l-06',
          'Bodega Tibás',
          sinpe: '88884402',
          email: 'bodega@ferreterialospinos.cr',
          bank: 'BCR',
          status: 'connected',
          lastSync: at(28, 15, 10),
        ),
      ],
      'activity': [
        audit('a-04', 'company.suspended', [
          'Ferretería Los Pinos',
          'falta de pago',
        ], at(28, 15, 40)),
      ],
    },
    {
      'id': 'co-04',
      'code': 'SV-0121',
      'name': 'Farmacia San Rafael',
      'legal_id': '3-101-121004',
      'status': 'active',
      'created_at': at(372, 11, 0),
      'license_plan': 'pro',
      'license_status': 'expired',
      'license_starts_at': at(372, 0, 0),
      'license_ends_at': inDays(-8),
      'max_users': 6,
      'max_locations': 1,
      'transactions_total': 5230,
      'customers_total': 1190,
      'last_activity_at': at(16, 10, 5),
      'users': [
        user('u-09', 'Sara Villalobos', 'sara', 'admin', at(16, 10, 5)),
      ],
      'locations': [
        location(
          'l-07',
          'Local principal',
          sinpe: '88885501',
          email: 'ventas@farmaciasanrafael.cr',
          bank: 'Banco Nacional',
          status: 'expired',
          lastSync: at(9, 8, 30),
        ),
      ],
      'activity': [
        audit('a-05', 'user.password_reset', [
          'Sara Villalobos',
          'Farmacia San Rafael',
        ], at(16, 10, 5)),
        audit(
          'a-06',
          'license.expired',
          ['Farmacia San Rafael'],
          at(7, 0, 0),
          actor: null,
        ),
      ],
    },
    {
      'id': 'co-05',
      'code': 'SV-0133',
      'name': 'Café Montaña',
      'legal_id': '3-101-133005',
      'status': 'active',
      'created_at': at(353, 14, 20),
      'license_plan': 'enterprise',
      'license_status': 'active',
      'license_starts_at': at(353, 0, 0),
      'license_ends_at': inDays(12),
      'max_users': 15,
      'max_locations': 3,
      'transactions_total': 2664,
      'customers_total': 690,
      'last_activity_at': minutesAgo(95),
      'users': [
        user('u-10', 'Andrea Rojas', 'andrea', 'admin', at(0, 6, 50)),
        user('u-11', 'Felipe Mora', 'felipe', 'employee', minutesAgo(95)),
      ],
      'locations': [
        location(
          'l-08',
          'Local principal',
          sinpe: '88886601',
          email: 'pagos@cafemontana.cr',
          bank: 'BAC Credomatic',
          status: 'sync_error',
          lastSync: minutesAgo(180),
        ),
      ],
      'activity': [
        audit('a-07', 'user.created', [
          'Felipe Mora',
          'Café Montaña',
        ], at(4, 11, 30)),
        audit('a-08', 'license.updated', [
          'Café Montaña',
          'Empresa',
        ], at(2, 16, 0)),
      ],
    },
    {
      'id': 'co-06',
      'code': 'SV-0164',
      'name': 'Salón Bella Vista',
      'legal_id': '3-101-164006',
      'status': 'active',
      'created_at': at(12, 9, 12),
      'license_plan': 'basic',
      'license_status': 'active',
      'license_starts_at': at(12, 0, 0),
      'license_ends_at': inDays(28),
      'max_users': 3,
      'max_locations': 1,
      'transactions_total': 96,
      'customers_total': 41,
      'last_activity_at': at(1, 12, 0),
      'users': [
        user('u-12', 'Carolina Soto', 'carolina', 'admin', at(1, 12, 0)),
      ],
      'locations': [
        location(
          'l-09',
          'Local principal',
          sinpe: '88887701',
          email: 'citas@salonbellavista.cr',
          bank: 'Davivienda',
          status: 'connected',
          lastSync: minutesAgo(4),
        ),
      ],
      'activity': [
        audit('a-09', 'company.created', ['Salón Bella Vista'], at(12, 9, 12)),
      ],
    },
  ];

  // Correo de cada usuario (dominio de su comercio, como en el prototipo) y
  // locales asignados a cada empleado (SPEC R8: al menos uno).
  const domains = {
    'co-01': 'panaderialaesquina.cr',
    'co-02': 'sodaelrinconcito.cr',
    'co-03': 'ferreterialospinos.cr',
    'co-04': 'farmaciasanrafael.cr',
    'co-05': 'cafemontana.cr',
    'co-06': 'salonbellavista.cr',
  };
  for (final c in companies) {
    final locationIds = [
      for (final l in (c['locations'] as List).cast<Map<String, dynamic>>())
        l['id'] as String,
    ];
    for (final u in (c['users'] as List).cast<Map<String, dynamic>>()) {
      u['email'] = '${u['username']}@${domains[c['id']]}';
      u['location_ids'] = u['role'] != 'employee'
          ? <String>[]
          : u['username'] == 'diego'
          ? ['l-02']
          : locationIds;
    }
  }
  return companies;
}

/// Auditoría de plataforma que no pertenece a una compañía (scope
/// `platform`, `company_id` nulo), como los ingresos del Super Admin.
List<Map<String, dynamic>> platformActivitySeed(DateTime nowUtc) => [
  {
    'id': 'a-p01',
    'action': 'auth.login',
    'actor_name': 'Marcela Vega',
    'detail': ['Panel administrativo'],
    'created_at': nowUtc.subtract(const Duration(minutes: 4)).toIso8601String(),
  },
];

/// `platform_settings`: una fila por clave (`key`, `value`), como la tabla
/// del SPEC. La verificación en dos pasos del Super Admin empieza activa
/// (SPEC, pregunta 9: obligatoria para Super Admin en el MVP).
List<Map<String, dynamic>> platformSettingsSeed() => [
  {'key': 'support_email', 'value': 'soporte@sinpeverify.cr'},
  {'key': 'support_phone', 'value': '40001234'},
  {'key': 'expiry_warning_days', 'value': 30},
  {'key': 'auto_block_on_expiry', 'value': true},
  {'key': 'notify_company_admins', 'value': true},
  {'key': 'require_2fa_super_admin', 'value': true},
];
