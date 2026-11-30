import 'package:flutter/material.dart';

enum InstitutionalInfoType {
  privacyPolicy,
  termsOfUse,
  aboutUs,
}

class InstitutionalInfoScreen extends StatelessWidget {
  final InstitutionalInfoType type;

  const InstitutionalInfoScreen({
    super.key,
    required this.type,
  });

  String get _title {
    switch (type) {
      case InstitutionalInfoType.privacyPolicy:
        return 'Política de privacidad';
      case InstitutionalInfoType.termsOfUse:
        return 'Términos de uso';
      case InstitutionalInfoType.aboutUs:
        return 'Sobre nosotros';
    }
  }

  IconData get _icon {
    switch (type) {
      case InstitutionalInfoType.privacyPolicy:
        return Icons.privacy_tip_outlined;
      case InstitutionalInfoType.termsOfUse:
        return Icons.description_outlined;
      case InstitutionalInfoType.aboutUs:
        return Icons.info_outline;
    }
  }

  @override
  Widget build(BuildContext context) {
    if (type == InstitutionalInfoType.termsOfUse) {
      return DefaultTabController(
        length: 2,
        child: Scaffold(
          appBar: AppBar(
            title: Text(_title),
            bottom: const TabBar(
              labelColor: Colors.white,
              unselectedLabelColor: Colors.white70,
              indicatorColor: Colors.white,
              labelStyle: TextStyle(fontWeight: FontWeight.bold),
              tabs: [
                Tab(text: 'Manual técnico'),
                Tab(text: 'Manual de usuario'),
              ],
            ),
          ),
          body: const TabBarView(
            children: [
              _SectionsList(
                title: 'Manual técnico',
                subtitle: 'Arquitectura, configuración, despliegue y mantenimiento',
                icon: Icons.build_outlined,
                sections: _technicalManualSections,
              ),
              _SectionsList(
                title: 'Manual de usuario',
                subtitle: 'Guía paso a paso para docentes y uso en aula',
                icon: Icons.menu_book_outlined,
                sections: _userManualSections,
              ),
            ],
          ),
        ),
      );
    }

    if (type == InstitutionalInfoType.aboutUs) {
      return DefaultTabController(
        length: 2,
        child: Scaffold(
          appBar: AppBar(
            title: Text(_title),
            bottom: const TabBar(
              labelColor: Colors.white,
              unselectedLabelColor: Colors.white70,
              indicatorColor: Colors.white,
              labelStyle: TextStyle(fontWeight: FontWeight.bold),
              tabs: [
                Tab(text: 'Documento de soporte'),
                Tab(text: 'Acerca de AsisTech'),
              ],
            ),
          ),
          body: const TabBarView(
            children: [
              _SectionsList(
                title: 'Documento de soporte',
                subtitle: 'Ayuda, problemas frecuentes y niveles de atención',
                icon: Icons.support_agent_outlined,
                sections: _supportDocSections,
              ),
              _SectionsList(
                title: 'Acerca de AsisTech',
                subtitle: 'Propósito, funcionamiento, tecnología y principios',
                icon: Icons.info_outline,
                sections: _aboutAsisTechSections,
              ),
            ],
          ),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(title: Text(_title)),
      body: _SectionsList(
        title: _title,
        subtitle: 'Última actualización: 29 de noviembre de 2026.',
        icon: _icon,
        sections: _privacyPolicySections,
      ),
    );
  }
}

class _SectionsList extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final List<_Section> sections;

  const _SectionsList({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.sections,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: sections.length + 2,
      itemBuilder: (context, index) {
        if (index == 0) {
          return Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  Icon(icon, color: colors.primary, size: 28),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          title,
                          style: Theme.of(context)
                              .textTheme
                              .titleMedium
                              ?.copyWith(fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          subtitle,
                          style: Theme.of(context)
                              .textTheme
                              .bodySmall
                              ?.copyWith(color: colors.onSurfaceVariant),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        }
        if (index == sections.length + 1) {
          return const SizedBox(height: 24);
        }
        final section = sections[index - 1];
        return Padding(
          padding: const EdgeInsets.only(top: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                section.title,
                style: Theme.of(context).textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: colors.primary,
                    ),
              ),
              const SizedBox(height: 6),
              if (section.table != null) ...[
                _SectionTable(rows: section.table!),
                if (section.body.isNotEmpty) const SizedBox(height: 8),
              ],
              if (section.body.isNotEmpty)
                Text(
                  section.body,
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
            ],
          ),
        );
      },
    );
  }
}

class _SectionTable extends StatelessWidget {
  final List<List<String>> rows;

  const _SectionTable({required this.rows});

  @override
  Widget build(BuildContext context) {
    final colCount = rows.isEmpty ? 2 : rows.first.length;
    final columnWidths = <int, TableColumnWidth>{};
    if (colCount == 2) {
      columnWidths[0] = const FlexColumnWidth(1.1);
      columnWidths[1] = const FlexColumnWidth(2);
    } else if (colCount == 3) {
      columnWidths[0] = const FlexColumnWidth(1);
      columnWidths[1] = const FlexColumnWidth(1.5);
      columnWidths[2] = const FlexColumnWidth(1.5);
    }

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(10),
        child: Table(
          columnWidths: columnWidths,
          border: TableBorder.all(
            color: Colors.grey.shade300,
            width: 0.5,
          ),
          children: rows.asMap().entries.map((entry) {
            final isHeader = entry.key == 0;
            return TableRow(
              decoration: isHeader
                  ? BoxDecoration(
                      color: Theme.of(context)
                          .colorScheme
                          .surfaceContainerHighest
                          .withValues(alpha: 0.5),
                    )
                  : null,
              children: entry.value
                  .map(
                    (cell) => Padding(
                      padding: const EdgeInsets.all(8),
                      child: Text(
                        cell,
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              fontWeight: isHeader
                                  ? FontWeight.bold
                                  : FontWeight.normal,
                            ),
                      ),
                    ),
                  )
                  .toList(),
            );
          }).toList(),
        ),
      ),
    );
  }
}

class _Section {
  final String title;
  final String body;
  final List<List<String>>? table;
  const _Section(this.title, this.body, {this.table});
}

const _privacyPolicySections = <_Section>[
  _Section(
    '1. Introducción',
    'Esta política explica qué datos personales trata AsisTech, para qué los '
        'usa, cómo los protege y qué derechos tienen las personas titulares. '
        'AsisTech es un sistema de la Universidad Politécnica Estatal del Carchi '
        '(UPEC) para registrar la asistencia mediante reconocimiento facial.',
  ),
  _Section(
    '2. Responsable del tratamiento',
    'El responsable del tratamiento es la UPEC, a través de las unidades que '
        'administran AsisTech. Los medios de contacto se indican en el '
        'Documento de Soporte.',
  ),
  _Section(
    '3. Datos que se tratan',
    'Los datos biométricos son datos personales de especial protección. Solo '
        'se usan para identificar al estudiante dentro de AsisTech.',
    table: [
      ['Titular', 'Datos'],
      [
        'Docentes',
        'Correo institucional, nombre completo, cédula, facultad, carrera y '
            'proveedor de autenticación.'
      ],
      [
        'Estudiantes',
        'Código estudiantil, nombre completo, nivel y paralelo, correo, '
            'materias en las que está inscrito.'
      ],
      [
        'Datos biométricos',
        'Fotografías del rostro de los estudiantes y las plantillas numéricas '
            '(vectores de características) calculadas a partir de ellas.'
      ],
      [
        'Asistencia',
        'Estado por periodo (presente, atrasado, ausente), fecha, hora y '
            'método de registro (reconocimiento facial, manual o regla automática).'
      ],
      [
        'Dispositivos',
        'Identificación, tipo, ubicación del aula, estado y última actividad '
            'de las cámaras.'
      ],
      [
        'Técnicos',
        'Registros de funcionamiento del servidor y datos necesarios para la '
            'conexión.'
      ],
    ],
  ),
  _Section(
    '4. Finalidades',
    '• Registrar y consultar la asistencia a clases.\n'
        '• Generar reportes de asistencia para los docentes.\n'
        '• Permitir el inicio de sesión de los docentes con su cuenta '
        'institucional.\n'
        '• Operar, mantener y mejorar la seguridad y el funcionamiento del '
        'sistema.\n\n'
        'Los datos no se usan para publicidad, ni para perfilar a las personas '
        'con fines distintos a la asistencia, ni se venden a terceros.',
  ),
  _Section(
    '5. Base de legitimación',
    'El tratamiento se apoya en la función académica de la institución y en '
        'el consentimiento informado de los titulares para el uso de sus datos '
        'biométricos, conforme a la normativa ecuatoriana de protección de '
        'datos personales. Los estudiantes deben ser informados antes de '
        'registrar su rostro y pueden solicitar información sobre su '
        'tratamiento.',
  ),
  _Section(
    '6. Permisos de la aplicación',
    '• Cámara: captura de fotos para el enrolamiento y la toma de asistencia.\n'
        '• Micrófono: reconocimiento de voz para el asistente Carchito. El '
        'audio se transcribe para interpretar la orden.\n'
        '• Internet: comunicación con el servidor.\n'
        '• Aplicación de cámara J2: solo usa Internet, cámara, estado de '
        'Wi-Fi, bloqueo de suspensión y arranque; no accede a micrófono, '
        'contactos ni almacenamiento.\n\n'
        'La aplicación pide la aceptación de esta política antes de su uso.',
  ),
  _Section(
    '7. Dónde y cómo se almacenan los datos',
    'Los datos se guardan en una base de datos PostgreSQL alojada en Supabase '
        'y el servicio se ejecuta en Render. Las fotos de referencia se '
        'almacenan en la base de datos. Para evitar duplicados, de cada foto '
        'se calcula una huella (hash SHA-256).',
  ),
  _Section(
    '8. Con quién se comparten',
    '• Con los docentes autorizados, solo respecto de las materias que les '
        'corresponden.\n'
        '• Con proveedores tecnológicos que alojan el servicio (Supabase y '
        'Render) y con Microsoft para la autenticación, en la medida '
        'necesaria para prestar el servicio.\n'
        '• Con autoridades, cuando una norma o resolución lo exija.',
  ),
  _Section(
    '9. Conservación',
    'Los datos se conservan mientras sean necesarios para las finalidades '
        'descritas y durante los plazos académicos y legales aplicables. La '
        'institución definirá los plazos concretos; al terminar, las fotos y '
        'plantillas biométricas deben eliminarse.',
  ),
  _Section(
    '10. Seguridad',
    '• Autenticación de docentes con cuentas institucionales de Microsoft y '
        'validación del token en el servidor.\n'
        '• Comunicación cifrada mediante HTTPS.\n'
        '• Acceso a la base de datos mediante credenciales protegidas y '
        'consultas parametrizadas.\n'
        '• Límites de tamaño y validación de las imágenes recibidas.\n'
        '• Permisos mínimos en las aplicaciones.\n\n'
        'Ningún sistema es completamente invulnerable. Si se detecta un '
        'incidente que afecte datos personales, la institución actuará según '
        'la normativa vigente.',
  ),
  _Section(
    '11. Derechos de los titulares',
    'Toda persona puede solicitar el acceso a sus datos, su rectificación, '
        'su actualización, su eliminación, la oposición a su tratamiento, la '
        'limitación del tratamiento y la portabilidad, así como no ser objeto '
        'de decisiones basadas únicamente en tratamientos automatizados que le '
        'afecten. En AsisTech, los docentes pueden corregir manualmente '
        'cualquier resultado de reconocimiento. Para ejercer sus derechos, '
        'utilice los canales indicados en el Documento de Soporte.',
  ),
  _Section(
    '12. Menores de edad',
    'AsisTech está destinado a la comunidad universitaria. Si se registra a '
        'una persona menor de edad, deberá contarse con la autorización de su '
        'representante legal.',
  ),
  _Section(
    '13. Cambios en esta política',
    'La política puede actualizarse. Cuando haya cambios relevantes, la '
        'aplicación solicitará nuevamente su aceptación.',
  ),
];

const _technicalManualSections = <_Section>[
  _Section(
    '1. Propósito',
    'Este manual describe la arquitectura, los componentes, la configuración, '
        'el despliegue y el mantenimiento de AsisTech. Está dirigido al '
        'personal técnico que instala, opera o evoluciona el sistema.',
  ),
  _Section(
    '2. Visión general de la arquitectura',
    'AsisTech sigue un modelo cliente-servidor con tres clientes y un backend '
        'central, organizado en capas: presentación, API, lógica de negocio y '
        'datos.',
    table: [
      ['Capa', 'Componentes', 'Tecnología'],
      [
        'Presentación',
        'App docente; app de cámara para Galaxy J2; página web de tablet',
        'Flutter/Dart; Java (Android 5.1.1); HTML y JavaScript'
      ],
      [
        'Comunicación',
        'API REST sobre HTTPS, JSON, imágenes en Base64',
        'TLS 1.2/1.3'
      ],
      [
        'API',
        'Siete blueprints: auth, academic, attendance, cameras, devices, '
            'enrollment, voice',
        'Flask 3 y Gunicorn'
      ],
      [
        'Lógica de negocio',
        'Motor facial, reglas de asistencia, asistente de voz, reportes, '
            'validación de tokens',
        'OpenCV, openpyxl, PyJWT'
      ],
      [
        'Datos',
        'Base de datos relacional y modelos ONNX',
        'PostgreSQL (Supabase) o SQLite; psycopg 3'
      ],
    ],
  ),
  _Section(
    '3. Estructura del código',
    '',
    table: [
      ['Carpeta o archivo', 'Contenido'],
      [
        'backend_vision/',
        'Servidor Flask: server.py, runtime.py, app_config.py, face_engine.py, '
            'database.py, supabase_adapter.py, carchito_voice.py, routes/, '
            'templates/, models/'
      ],
      [
        'mobile_app/',
        'App Flutter: lib/screens, lib/services, lib/models, lib/core'
      ],
      [
        'j2_camera_app/',
        'App Android en Java: MainActivity y BootReceiver'
      ],
      [
        'render.yaml',
        'Definición del servicio de despliegue en Render'
      ],
      [
        'GUIA_TECNICA_Y_EXPLICACION_PROYECTO.md',
        'Guía técnica incluida en el repositorio'
      ],
    ],
  ),
  _Section(
    '4. Backend',
    '4.1 Arranque\n'
        'server.py contiene la función create_app(), que crea la aplicación '
        'Flask, habilita CORS, registra los blueprints, expone /health y lanza '
        'un hilo en segundo plano que aplica las ausencias programadas cada 60 '
        'segundos. runtime.py mantiene el estado compartido: el motor facial, '
        'el asistente de voz, las cámaras de tablet en memoria y la validación '
        'del token de Microsoft.\n\n'
        '4.2 Endpoints principales',
    table: [
      ['Método', 'Ruta', 'Función'],
      ['GET', '/health, /api/health', 'Estado del servicio'],
      ['POST', '/api/auth/microsoft', 'Valida el id_token y devuelve el docente'],
      ['GET', '/api/materias', 'Materias del docente'],
      ['GET', '/api/asistencia/resumen', 'Resumen de asistencia por periodo'],
      ['GET', '/api/asistencia/reporte/excel', 'Reporte en .xlsx'],
      ['POST', '/api/asistencia/manual', 'Registro o corrección manual'],
      ['POST', '/api/estudiantes/enrolar', 'Alta de estudiante con fotos'],
      ['POST', '/api/camara/iniciar y /detener', 'Escaneo con cámara del servidor'],
      ['GET', '/api/camara/tablet/dispositivos', 'Cámaras remotas conectadas'],
      ['POST', '/api/camara/tablet/heartbeat', 'Latido y órdenes pendientes'],
      ['POST', '/api/camara/tablet/resultado', 'Fotogramas y resultado de reconocimiento'],
      ['POST', '/api/camara/tablet/comando', 'Orden de iniciar o detener'],
      ['POST', '/api/camara/telefono/escanear', 'Reconocimiento desde una foto en Base64'],
      ['POST', '/api/carchito/comando', 'Comando de voz'],
      ['GET', '/tablet-camera', 'Página web de cámara para tablet'],
    ],
  ),
  _Section(
    '4.3 Variables de entorno',
    '',
    table: [
      ['Variable', 'Descripción'],
      [
        'USE_SUPABASE',
        'Activa PostgreSQL en la nube; si es falso se usa SQLite local'
      ],
      [
        'SUPABASE_DB_URL',
        'Cadena de conexión a PostgreSQL (secreto)'
      ],
      [
        'ASISTECH_ENABLE_BG_WORKER',
        'Activa el worker de ausencias programadas'
      ],
      [
        'TZ',
        'Zona horaria; el sistema usa America/Guayaquil'
      ],
      [
        'ASISTECH_RECOGNITION_THRESHOLD',
        'Umbral de similitud (0,52 por defecto)'
      ],
      [
        'ASISTECH_MIN_MARGIN',
        'Margen mínimo sobre el segundo candidato (0,10 por defecto)'
      ],
    ],
  ),
  _Section(
    '5. Motor de reconocimiento facial',
    '• Se decodifica la imagen, se limita su resolución y se normaliza la '
        'iluminación con CLAHE.\n'
        '• YuNet detecta el rostro y cinco puntos de referencia.\n'
        '• Se descartan rostros no verticales.\n'
        '• SFace genera un embedding de 128 dimensiones normalizado.\n'
        '• Se compara por similitud coseno con las plantillas de los '
        'estudiantes inscritos.\n'
        '• Se acepta la identidad solo si supera el umbral y el margen frente '
        'al segundo mejor candidato.\n'
        '• Se valida la ventana de tiempo y se guarda la asistencia del periodo.\n\n'
        'Puntaje: Score = 0,8 × mejor coincidencia individual + 0,2 × similitud '
        'con el centroide del estudiante. Parámetros por defecto: umbral 0,52, '
        'margen 0,10, una coincidencia consecutiva requerida y ventana de '
        'confirmación de 5 segundos. Los modelos ONNX (YuNet y SFace) se '
        'encuentran en backend_vision/models.\n\n'
        'Limitación: el sistema no incluye detección de vida (liveness). La '
        'resistencia frente a fotos mostradas en pantalla depende del umbral y '
        'del margen.',
  ),
  _Section(
    '6. Reglas de asistencia',
    '• El escaneo facial solo registra durante los primeros 10 minutos de '
        'cada periodo.\n'
        '• Pasados 10 minutos, el worker marca como Ausente a quien no registró '
        '(método «Regla-10min»).\n'
        '• Cada periodo se guarda en asistencia_periodos; la tabla asistencias '
        'conserva un resumen compatible con versiones anteriores.\n'
        '• La edición manual no está sujeta a la ventana de 10 minutos.',
  ),
  _Section(
    '7. Base de datos',
    'La capa de datos usa un adaptador (supabase_adapter.py) que ofrece a '
        'psycopg la misma interfaz que sqlite3. Todas las consultas usan '
        'parámetros. Para migrar datos locales a Supabase existe el script '
        'migrar_sqlite_a_supabase.py.',
    table: [
      ['Tabla', 'Contenido'],
      [
        'docentes',
        'Correo institucional (único), nombre, cédula, facultad, carrera, '
            'proveedor de autenticación'
      ],
      [
        'materias',
        'Código (único), nombre, docente, horario, aula, periodo, nivel y '
            'paralelo, activo'
      ],
      [
        'estudiantes',
        'Código estudiantil (único), nombre, nivel y paralelo, correo, activo'
      ],
      [
        'materia_estudiantes',
        'Inscripción de estudiantes por materia'
      ],
      [
        'fotos_faciales_estudiantes',
        'Fotos de referencia como bytes, con ruta única y fecha'
      ],
      [
        'dispositivos_iot',
        'Nombre, tipo, IP, aula, estado y última actividad'
      ],
      [
        'asistencias',
        'Resumen por estudiante, materia y fecha'
      ],
      [
        'asistencia_periodos',
        'Estado por estudiante, materia, fecha y periodo, con método y hora'
      ],
    ],
  ),
  _Section(
    '8. Autenticación',
    'La app obtiene un id_token de Microsoft Entra ID con flutter_appauth. El '
        'backend valida la firma RS256 con las claves JWKS, y comprueba '
        'audiencia, emisor, caducidad y tenant. Solo se acepta un correo que '
        'exista en la tabla docentes; en otro caso responde 403.',
  ),
  _Section(
    '9. App docente (Flutter)',
    '• La URL del backend se define en compilación con '
        '--dart-define=API_BASE_URL=<url>.\n'
        '• Al abrir, la app consulta /health para activar el servicio si estaba '
        'inactivo y espera hasta 65 segundos.\n'
        '• Dependencias principales: camera, http, provider, speech_to_text, '
        'flutter_tts, flutter_appauth, shared_preferences y share_plus.\n'
        '• Compilación habitual: flutter pub get, luego flutter run o flutter '
        'build apk.',
  ),
  _Section(
    '10. App de cámara Galaxy J2',
    '• Android 5.1.1 (minSdk 22, targetSdk 28), Java, OkHttp 3.12.13 y '
        'Conscrypt 2.9.0 para TLS moderno.\n'
        '• Se inicia con el teléfono (BootReceiver), consulta al backend cada '
        '2 segundos y abre la cámara frontal al recibir la orden.\n'
        '• Permisos: Internet, cámara, estado de Wi-Fi, wake lock y arranque. '
        'No usa micrófono ni almacenamiento.\n'
        '• Se compila con Gradle desde la carpeta j2_camera_app; la URL del '
        'servidor se configura en build.gradle.',
  ),
  _Section(
    '11. Despliegue',
    '• Render construye la imagen Docker de backend_vision (Python 3.11) y '
        'expone el puerto 10000.\n'
        '• Gunicorn se ejecuta con 1 worker y 4 hilos; el tiempo máximo por '
        'solicitud es de 120 segundos.\n'
        '• El health check usa /health. El plan gratuito de Render suspende el '
        'contenedor por inactividad.\n'
        '• La base de datos de producción es Supabase PostgreSQL; la cadena de '
        'conexión se guarda como variable secreta.\n'
        '• Para HTTPS en red local, generate_local_cert.py crea una autoridad '
        'certificadora y un certificado propios.',
  ),
  _Section(
    '12. Pruebas',
    'El backend incluye pruebas unittest del motor facial, el enrolamiento, '
        'la inscripción por materia, la autenticación de administrador y el '
        'asistente de voz. La app Flutter incluye pruebas de widget y de '
        'interpretación de comandos de voz.',
  ),
  _Section(
    '13. Seguridad: puntos a reforzar',
    '• Proteger todos los endpoints con un token de sesión y verificar la '
        'pertenencia de la materia al docente.\n'
        '• Eliminar o proteger con secreto el acceso de administrador y '
        'deshabilitarlo en producción.\n'
        '• Restringir CORS a los orígenes necesarios.\n'
        '• Mantener fuera del repositorio copias de la base de datos, '
        'certificados y secretos.\n'
        '• Valorar el cifrado de las fotos biométricas y la detección de vida.',
  ),
  _Section(
    '14. Mantenimiento',
    '• Respaldar periódicamente la base de datos.\n'
        '• Revisar y recalibrar el umbral de reconocimiento cuando cambie el '
        'número de estudiantes o las condiciones de captura.\n'
        '• Actualizar dependencias y revisar vulnerabilidades.\n'
        '• Supervisar el servicio mediante /health.\n\n'
        'Limitaciones de escala: el estado de las cámaras de tablet está en '
        'memoria y el servicio usa un solo worker.',
  ),
];

const _userManualSections = <_Section>[
  _Section(
    '1. Introducción',
    'AsisTech es una aplicación que registra la asistencia de los estudiantes '
        'mediante reconocimiento facial. El docente inicia la toma de '
        'asistencia desde su teléfono, una cámara instalada en el aula captura '
        'los rostros y el sistema marca automáticamente a los estudiantes '
        'presentes. Este manual explica cómo usar la aplicación paso a paso.',
  ),
  _Section(
    '2. Antes de comenzar',
    '• Una cuenta institucional de Microsoft registrada previamente como '
        'docente en AsisTech.\n'
        '• La aplicación AsisTech instalada en el teléfono, con conexión a '
        'Internet.\n'
        '• Una cámara en el aula: un teléfono Samsung Galaxy J2 con la '
        'aplicación de cámara de AsisTech, o una tablet con el navegador '
        'Chrome.\n'
        '• Estudiantes registrados (con sus fotos) e inscritos en la materia.',
  ),
  _Section(
    '3. Primer ingreso',
    '1. Abra la aplicación. Si el servicio estuvo inactivo, el primer '
        'arranque puede tardar hasta un minuto; espere sin cerrar la aplicación.\n'
        '2. Lea y acepte la política de privacidad.\n'
        '3. Conceda los permisos de cámara y micrófono cuando se soliciten. '
        'El micrófono se usa solo para el asistente de voz.\n'
        '4. Pulse el inicio de sesión con Microsoft e ingrese con su correo '
        'institucional.\n'
        '5. Si aparece un mensaje indicando que el correo no está registrado, '
        'solicite el alta al administrador (ver el Documento de Soporte).',
  ),
  _Section(
    '4. Elegir la materia',
    'Después de iniciar sesión, seleccione la materia en la que tomará '
        'asistencia. Solo se muestran las materias asignadas a su cuenta. El '
        'sistema evaluará únicamente a los estudiantes inscritos en la materia '
        'elegida.',
  ),
  _Section(
    '5. Panel principal',
    'El panel principal muestra el estado de asistencia de cada estudiante en '
        'cada periodo de la clase, junto con indicadores generales del grupo. '
        'Desde aquí accede a las cámaras, al asistente de voz, al registro de '
        'estudiantes, a los reportes y a los ajustes.\n\n'
        'Estados de asistencia',
    table: [
      ['Estado', 'Significado'],
      [
        'Presente',
        'El estudiante fue reconocido dentro de los primeros 10 minutos del '
            'periodo.'
      ],
      [
        'Atrasado',
        'Llegó después de la ventana de puntualidad y el docente lo marcó así.'
      ],
      [
        'Ausente',
        'No fue registrado; el sistema lo marca automáticamente al pasar los '
            '10 minutos del periodo.'
      ],
      [
        'Pendiente',
        'El periodo aún no ha sido evaluado.'
      ],
    ],
  ),
  _Section(
    '6. Tomar asistencia con la cámara',
    '1. Verifique que la cámara del aula esté encendida y conectada a '
        'Internet.\n'
        '2. En la aplicación, abra la sección de cámaras y confirme que el '
        'dispositivo aparece como conectado.\n'
        '3. Pulse iniciar escaneo. La cámara recibirá la orden y comenzará a '
        'capturar.\n'
        '4. Pida a los estudiantes que miren hacia la cámara, uno a la vez o '
        'en grupo pequeño, con el rostro descubierto y bien iluminado.\n'
        '5. Observe cómo los estudiantes reconocidos pasan a Presente en el '
        'panel.\n'
        '6. Pulse detener escaneo cuando termine. La cámara también se detiene '
        'sola tras un tiempo.\n\n'
        'Regla de los 10 minutos: el reconocimiento facial solo registra '
        'asistencia durante los primeros 10 minutos de cada hora de clase. '
        'Fuera de esa ventana el sistema responde que está fuera de horario y '
        'no registra. Para casos excepcionales use la corrección manual.',
  ),
  _Section(
    '7. Corregir la asistencia manualmente',
    'Si un estudiante no fue reconocido o necesita otro estado, abra su '
        'tarjeta en el panel, elija el periodo y seleccione el estado correcto. '
        'La corrección manual queda registrada con el método «manual».',
  ),
  _Section(
    '8. Registrar estudiantes (enrolamiento)',
    'Para que el sistema reconozca a un estudiante, este debe tener fotos de '
        'referencia.\n'
        '1. Abra la sección de registro de estudiantes.\n'
        '2. Ingrese el código estudiantil y los datos solicitados, y elija la '
        'materia.\n'
        '3. Tome o seleccione las fotos del estudiante. Se permiten hasta 5 '
        'por envío y hasta 10 adicionales por estudiante.\n'
        '4. Envíe el registro y espere la confirmación.\n\n'
        'Requisitos de las fotos:\n'
        '• Debe verse exactamente un rostro, de frente y sin inclinación.\n'
        '• Buena iluminación, sin contraluz, sin gafas oscuras ni mascarilla.\n'
        '• Varias fotos con ligeras variaciones (expresión, distancia) mejoran '
        'el reconocimiento.\n'
        '• Las fotos repetidas se rechazan automáticamente.',
  ),
  _Section(
    '9. Asistente de voz Carchito',
    'Carchito permite dar órdenes habladas. Diga la frase de activación y '
        'luego la orden, por ejemplo: «Hola Carchito, toma asistencia». También '
        'puede consultar el estado de asistencia y escuchar un resumen. Hable '
        'cerca del teléfono y en un ambiente sin mucho ruido. Si prefiere no '
        'usar la voz, todas las funciones están disponibles con los botones.',
  ),
  _Section(
    '10. Reportes en Excel',
    'Desde el panel puede generar el reporte de asistencia de la materia en '
        'formato Excel (.xlsx) y compartirlo con las aplicaciones instaladas en '
        'su teléfono, como el correo o el almacenamiento en la nube.',
  ),
  _Section(
    '11. Preparar la cámara del aula',
    'Con Galaxy J2:\n'
        '• La aplicación de cámara se inicia sola al encender el teléfono y '
        'espera las órdenes del sistema.\n'
        '• Colóquelo en un soporte fijo, con la cámara frontal orientada a la '
        'zona de entrada o de los pupitres.\n'
        '• Manténgalo con carga y con Wi-Fi.\n\n'
        'Con tablet:\n'
        '• Abra Chrome y entre a la dirección del servidor seguida de '
        '/tablet-camera.\n'
        '• Permita el uso de la cámara cuando el navegador lo pida.\n'
        '• Deje la pestaña abierta y la pantalla encendida durante la clase.',
  ),
  _Section(
    '12. Recomendaciones',
    '• Pruebe el sistema unos minutos antes de iniciar la clase.\n'
        '• Mantenga la cámara a la altura de los rostros y con luz frontal.\n'
        '• Informe a los estudiantes sobre el uso de su imagen y el tratamiento '
        'de sus datos.\n'
        '• Revise el panel al final del periodo y corrija lo necesario.\n'
        '• Cierre la sesión si usa un teléfono compartido.',
  ),
  _Section(
    '13. ¿Necesita ayuda?',
    'Consulte el Documento de Soporte para ver las soluciones a los problemas '
        'más comunes y los canales de contacto.',
  ),
];

const _supportDocSections = <_Section>[
  _Section(
    '1. Objetivo',
    'Este documento ayuda a resolver los problemas más frecuentes de AsisTech '
        'y explica cómo solicitar ayuda cuando no se pueden resolver por '
        'cuenta propia.',
  ),
  _Section(
    '2. Canales de ayuda',
    'Los datos de contacto del soporte (correo, teléfono) los gestiona el '
        'administrador del sistema. Para solicitar ayuda, el docente puede '
        'dirigirse a:\n'
        '• El administrador de AsisTech.\n'
        '• La unidad de tecnologías de la información de la institución.\n'
        '• La opción de comentarios de la aplicación, cuando esté disponible.',
  ),
  _Section(
    '3. Antes de pedir ayuda',
    '• Compruebe que el teléfono tiene conexión a Internet.\n'
        '• Cierre y vuelva a abrir la aplicación; si el servicio estuvo '
        'inactivo, espere hasta un minuto.\n'
        '• Verifique que la cámara del aula está encendida y conectada.\n'
        '• Revise que está dentro de los primeros 10 minutos del periodo.',
  ),
  _Section(
    '4. Información que debe incluir en su solicitud',
    '• Correo institucional con el que inicia sesión.\n'
        '• Materia y periodo afectados, con fecha y hora aproximadas.\n'
        '• Descripción del problema y el mensaje que muestra la aplicación.\n'
        '• Dispositivo utilizado (modelo del teléfono, cámara J2 o tablet) y '
        'versión de Android.\n'
        '• Si el problema se repite siempre o solo a veces.\n\n'
        'No envíe contraseñas ni fotografías de los estudiantes por correo o '
        'mensajería.',
  ),
  _Section(
    '5. Problemas frecuentes y soluciones — Acceso',
    '',
    table: [
      ['Problema', 'Qué hacer'],
      [
        'La aplicación tarda mucho en abrir',
        'El servicio puede estar reactivándose tras un tiempo de inactividad. '
            'Espere hasta un minuto y reintente.'
      ],
      [
        'Mensaje de que el correo no está registrado',
        'Su cuenta no está dada de alta como docente. Solicite el registro al '
            'administrador.'
      ],
      [
        'No puedo iniciar sesión con Microsoft',
        'Verifique que usa el correo institucional, su conexión y que la '
            'contraseña es correcta. Si persiste, restablezca la contraseña '
            'con la institución.'
      ],
      [
        'No veo mis materias',
        'Pida al administrador que confirme que las materias están asignadas '
            'a su correo.'
      ],
    ],
  ),
  _Section(
    'Cámara y escaneo',
    '',
    table: [
      ['Problema', 'Qué hacer'],
      [
        'La cámara no aparece como conectada',
        'Revise la conexión Wi-Fi de la cámara. En la tablet, mantenga abierta '
            'la pestaña /tablet-camera. En el J2, reinicie el teléfono para que '
            'la aplicación arranque.'
      ],
      [
        'El escaneo no inicia',
        'Confirme que el dispositivo aparece como conectado y vuelva a pulsar '
            'iniciar. La orden se entrega en pocos segundos.'
      ],
      [
        'La tablet no muestra la imagen',
        'Permita el acceso a la cámara en el navegador y use la dirección con '
            'HTTPS.'
      ],
      [
        'El J2 no se conecta',
        'Compruebe que tiene Internet y que la dirección del servidor '
            'configurada es la correcta.'
      ],
      [
        'La cámara se detiene sola',
        'Es el comportamiento normal tras un tiempo de captura; vuelva a '
            'iniciar el escaneo si lo necesita.'
      ],
    ],
  ),
  _Section(
    'Reconocimiento y asistencia',
    '',
    table: [
      ['Problema', 'Qué hacer'],
      [
        'Aparece «fuera de horario»',
        'El reconocimiento solo registra en los primeros 10 minutos del '
            'periodo. Use la corrección manual.'
      ],
      [
        'Un estudiante no es reconocido',
        'Mejore la luz frontal, acerque la cámara y pídale que mire de frente '
            'sin mascarilla. Si persiste, agregue más fotos en el registro del '
            'estudiante o corríjalo manualmente.'
      ],
      [
        'No se detecta ningún rostro',
        'Revise el ángulo y la altura de la cámara, la iluminación y que el '
            'lente esté limpio.'
      ],
      [
        'Un estudiante fue marcado por otra persona',
        'Corrija el estado manualmente y reporte el caso a soporte con la fecha '
            'y el periodo.'
      ],
      [
        'Un estudiante no aparece en la lista',
        'Verifique que está inscrito en la materia; si no, pida su '
            'inscripción al administrador.'
      ],
      [
        'El registro de fotos es rechazado',
        'Cada foto debe mostrar exactamente un rostro y no repetirse. Se '
            'permiten hasta 5 por envío.'
      ],
    ],
  ),
  _Section(
    'Reportes y voz',
    '',
    table: [
      ['Problema', 'Qué hacer'],
      [
        'No se descarga el reporte',
        'Compruebe la conexión e inténtelo de nuevo. Verifique que hay una '
            'aplicación para abrir archivos Excel.'
      ],
      [
        'Carchito no me entiende',
        'Diga «Hola Carchito» claramente, hable cerca del teléfono, y revise '
            'el permiso del micrófono. Puede usar los botones en su lugar.'
      ],
      [
        'Carchito no responde en voz alta',
        'Revise el volumen y que el teléfono no está en silencio.'
      ],
    ],
  ),
  _Section(
    '6. Preguntas frecuentes',
    '¿Puedo tomar asistencia sin Internet?\n'
        'No. La aplicación, las cámaras y el servidor necesitan conexión. Use '
        'un método alterno y registre después con la corrección manual.\n\n'
        '¿Qué pasa si llego después de los 10 minutos?\n'
        'El reconocimiento automático no registrará la asistencia. El docente '
        'puede marcar manualmente el estado que corresponda.\n\n'
        '¿Se guardan los videos?\n'
        'El sistema procesa fotogramas para el reconocimiento; no está diseñado '
        'para guardar video de las clases. Consulte la Política de privacidad '
        'para más detalles.\n\n'
        '¿Cómo solicito la eliminación de mis datos?\n'
        'Dirija su solicitud a los canales de soporte, indicando su nombre y '
        'código. La institución responderá según la Política de privacidad y la '
        'normativa vigente.',
  ),
  _Section(
    '7. Niveles de atención',
    '',
    table: [
      ['Nivel', 'Quién atiende', 'Tipo de caso'],
      [
        'Nivel 1',
        'Administrador de la facultad o carrera',
        'Altas de docentes y estudiantes, materias, dudas de uso'
      ],
      [
        'Nivel 2',
        'Unidad de tecnologías de la información',
        'Conectividad, dispositivos, cámaras, cuentas'
      ],
      [
        'Nivel 3',
        'Equipo técnico del sistema',
        'Fallas del servidor, base de datos o reconocimiento'
      ],
    ],
  ),
  _Section(
    '8. Incidentes de seguridad y privacidad',
    'Si pierde el teléfono con la aplicación abierta, sospecha de un acceso '
        'no autorizado o detecta que se han visto datos de estudiantes que no '
        'debía, avise de inmediato al soporte y cierre la sesión en sus '
        'dispositivos. Estos casos tienen prioridad.',
  ),
  _Section(
    '9. Documentos relacionados',
    'Manual de usuario, Manual técnico, Política de privacidad, Términos de '
        'uso y Acerca de AsisTech.',
  ),
];

const _aboutAsisTechSections = <_Section>[
  _Section(
    '¿Qué es AsisTech?',
    'AsisTech es un sistema de asistencia con reconocimiento facial y '
        'asistente de voz, desarrollado como proyecto académico en la '
        'Universidad Politécnica Estatal del Carchi (UPEC). Permite que los '
        'docentes tomen asistencia en pocos segundos, sin listas en papel y '
        'sin llamar a cada estudiante.',
  ),
  _Section(
    'Propósito',
    'Hacer más ágil, precisa y verificable la toma de asistencia, y liberar '
        'tiempo de clase para la enseñanza, respetando la privacidad de la '
        'comunidad universitaria.',
  ),
  _Section(
    '¿Cómo funciona?',
    '1. El docente inicia sesión con su cuenta institucional de Microsoft y '
        'elige la materia.\n'
        '2. Desde la aplicación ordena iniciar el escaneo.\n'
        '3. Una cámara en el aula (un teléfono Galaxy J2 o una tablet) captura '
        'los rostros.\n'
        '4. El servidor identifica a los estudiantes inscritos y registra su '
        'asistencia.\n'
        '5. El docente revisa el panel, corrige si hace falta y descarga el '
        'reporte.',
  ),
  _Section(
    'Características principales',
    '• Reconocimiento facial con detección YuNet y reconocimiento SFace.\n'
        '• Regla académica de puntualidad: registro durante los primeros 10 '
        'minutos de cada periodo y marcado automático de ausencias.\n'
        '• Asistencia por periodos dentro de una misma clase.\n'
        '• Corrección manual de resultados por el docente.\n'
        '• Asistente de voz «Carchito» para dar órdenes y consultar el estado '
        'de la asistencia.\n'
        '• Reportes de asistencia en Excel.\n'
        '• Uso de dispositivos de bajo costo como cámaras, incluido un Galaxy '
        'J2 con Android 5.1.1.\n'
        '• Inicio de sesión institucional con Microsoft.',
  ),
  _Section(
    'Componentes',
    '',
    table: [
      ['Componente', 'Descripción'],
      [
        'App docente',
        'Aplicación móvil Flutter para gestionar la asistencia, las cámaras, '
            'los estudiantes y los reportes.'
      ],
      [
        'App de cámara J2',
        'Aplicación Android ligera que convierte un teléfono antiguo en cámara '
            'de aula.'
      ],
      [
        'Cámara web de tablet',
        'Página que permite usar una tablet con Chrome como cámara.'
      ],
      [
        'Servidor',
        'Servicio Flask en Render con el motor de reconocimiento facial y las '
            'reglas de asistencia.'
      ],
      [
        'Base de datos',
        'PostgreSQL en Supabase.'
      ],
    ],
  ),
  _Section(
    'Tecnología',
    'Flutter y Dart, Java para Android, Python y Flask, OpenCV (YuNet y '
        'SFace), PostgreSQL en Supabase, Docker y Render, y Microsoft Entra ID '
        'para la autenticación.',
  ),
  _Section(
    'Principios',
    '• Privacidad: se tratan solo los datos necesarios y con el conocimiento '
        'de las personas.\n'
        '• Control humano: el docente siempre puede revisar y corregir.\n'
        '• Accesibilidad económica: funciona con equipos de bajo costo.\n'
        '• Transparencia: reglas claras de asistencia y de tratamiento de datos.',
  ),
  _Section(
    'A quién está dirigido',
    'A docentes de la UPEC que desean registrar la asistencia con rapidez, y '
        'a la institución que busca contar con información confiable de '
        'asistencia.',
  ),
  _Section(
    'Alcance y límites',
    '• AsisTech es una herramienta de apoyo; sus resultados deben ser '
        'verificados por el docente.\n'
        '• El reconocimiento depende de la luz, el ángulo y la calidad de las '
        'fotos de referencia.\n'
        '• No incluye por ahora detección de vida frente a fotos mostradas en '
        'pantalla.',
  ),
  _Section(
    'Documentos relacionados',
    'Manual de usuario, Manual técnico, Política de privacidad, Términos de '
        'uso y Documento de soporte.',
  ),
];
