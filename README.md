# RumboEC | Explora el mundo desde Ecuador

Aplicación móvil para conocer países y territorios, guardar destinos favoritos y llevar una bitácora de los viajes realizados o por realizar. Incluye modo claro y oscuro y permite consultar los datos guardados sin conexión.

## Autor y colaboradores

| Dato | Información |
|---|---|
| Estudiante | Eduardo Enrique Nicolalde Reinoso |
| GitHub | [enicolalde-hash](https://github.com/enicolalde-hash) |
| Institución | Universidad Ecotec |
| Asignatura | Programación para Dispositivos Móviles (Programación IV) |
| Docente | Gregorio Cruz |
| Actividad | Actividad Integradora |
| Colaboradores | [andresleto2014](https://github.com/andresleto2014), [robos-del](https://github.com/robos-del) |

Los usuarios indicados cuentan con acceso al repositorio.

## Capturas de la aplicación

Pantallas de RumboEC capturadas en el emulador Android durante el desarrollo.

| Inicio claro | Inicio oscuro | Explorador |
|:---:|:---:|:---:|
| ![Inicio claro](docs/capturas/inicio-claro.png) | ![Inicio oscuro](docs/capturas/inicio-oscuro.png) | ![Búsqueda por capital Quito](docs/capturas/explorador-busqueda.png) |

| Detalle de país | Mis destinos | Mi bitácora |
|:---:|:---:|:---:|
| ![Detalle de Argentina](docs/capturas/detalle-argentina.png) | ![Favoritos](docs/capturas/favoritos.png) | ![Bitácora](docs/capturas/bitacora.png) |

| Formulario de registro | Acciones de la bitácora |
|:---:|:---:|
| ![Formulario](docs/capturas/formulario.png) | ![Menú de acciones](docs/capturas/acciones-bitacora.png) |

## Funcionalidades implementadas

- Consulta de países y territorios mediante una API REST compatible con REST Countries v3.1. Durante las pruebas del proyecto se recuperaron 250 destinos.
- Búsqueda por nombre, código o capital y filtrado por región.
- Detalle con bandera, capital, población, idiomas y monedas, incluida una referencia a si el USD figura entre las monedas registradas del destino.
- Gestión de favoritos con consulta local; las imágenes de banderas pueden requerir Internet.
- Bitácora de viajes con creación, consulta, edición, cambio de estado y eliminación previa confirmación.
- Formulario con validación de destino (3–60 caracteres) y notas (10–300 caracteres), descontando espacios al inicio y al final.
- Persistencia de favoritos, bitácora y preferencia de tema mediante almacenamiento local.
- Indicadores de carga, mensajes de error y opción de reintentar las consultas.
- Modo claro y oscuro para las pantallas y componentes.

### Organización del código

```text
lib/
  controllers/   Estado de favoritos, bitácora y tema
  models/        Country y TravelEntry
  screens/       Seis pantallas y navegación
  services/      Consulta REST y almacenamiento local
  theme/         Configuración visual
  utils/         Búsqueda y filtrado
  widgets/       Componentes reutilizables
  main.dart      Punto de entrada
test/            Pruebas unitarias y de widgets
```

Las seis pantallas tienen entre 148 y 206 líneas de código, según la medición realizada al cierre funcional. Los resultados de las pruebas se encuentran en [docs/validacion.md](docs/validacion.md).

## Tecnologías y paquetes

| Tecnología o paquete | Uso |
|---|---|
| Flutter 3.50.1 y Dart 3.14.0 (SDK requerido: ^3.14.0) | Aplicación móvil, asincronía y null safety |
| `material_ui: ^1.1.0` | Componentes de interfaz |
| `http: ^1.6.0` | Peticiones HTTP y MockClient en las pruebas |
| `shared_preferences: ^2.5.6` | Almacenamiento de datos y preferencias locales |
| `flutter_test` | Pruebas unitarias y de widgets |
| `flutter_lints: ^6.0.0` | Análisis estático |
| Git y GitHub Desktop | Control de versiones y colaboración |

### API utilizada

El servicio `lib/services/country_service.dart` construye la URL HTTPS de la instancia `restcountries.conventus.de`, ruta `/v3.1/all`, con el parámetro `fields` para solicitar únicamente los datos necesarios. Se aplica un tiempo máximo de respuesta de 15 segundos, se valida HTTP 200 y se decodifica el cuerpo en UTF-8 antes de convertir el JSON a objetos `Country`.

```text
https://restcountries.conventus.de/v3.1/all?fields=cca3,name,translations,capital,region,subregion,population,flags,languages,currencies
```

La disponibilidad del explorador depende del servicio externo y de la conexión. Los registros locales son independientes de la API.

## Clonar y ejecutar

Requisitos: Flutter instalado con una versión de Dart compatible con `pubspec.yaml`, Android SDK y un emulador o dispositivo Android. El entorno de desarrollo utilizado es Windows.

Desde GitHub Desktop: **File → Clone repository → URL**, introducir `https://github.com/enicolalde-hash/AI1_DesarrolloMovil_EduardoNicolalde` y abrir la carpeta clonada en Visual Studio Code.

También se puede clonar mediante terminal:

```bash
git clone https://github.com/enicolalde-hash/AI1_DesarrolloMovil_EduardoNicolalde.git
cd AI1_DesarrolloMovil_EduardoNicolalde
flutter pub get
flutter devices
flutter run
```

Para el emulador empleado durante el desarrollo (si ya está configurado en el equipo):

```powershell
flutter emulators --launch Medium_Phone_API_37.0
flutter run -d emulator-5554 --host-vmservice-port=8181
```

Comprobar el identificador real con `flutter devices` antes de ejecutar.

### Validar y compilar

```bash
flutter analyze
flutter test
flutter build apk --release
```

La APK se genera normalmente en `build/app/outputs/flutter-apk/app-release.apk`.

## Investigación aplicada: pruebas automatizadas

El tema aplicado en RumboEC es el uso de pruebas unitarias y de widgets con Flutter. Las pruebas abarcan los modelos, el consumo de la API, los filtros, los favoritos, la bitácora, el formulario y el cambio de tema.

### Objetivo de las pruebas

Al modificar una pantalla o un servicio, es necesario comprobar que las funciones anteriores sigan trabajando correctamente. Las pruebas unitarias verifican la lógica de los modelos, servicios y controladores; las pruebas de widgets comprueban el comportamiento de la interfaz. El paquete `flutter_test` está configurado en `dev_dependencies` del archivo `pubspec.yaml`.

### Código aplicado en RumboEC

Archivo: [`test/country_service_test.dart`](test/country_service_test.dart).

```dart
final client = MockClient((request) async {
  return http.Response('Servicio no disponible', 503);
});
addTearDown(client.close);
final service = CountryService(client: client);
await expectLater(service.fetchCountries(), throwsA(isA<Exception>()));
```

El fragmento simula una respuesta HTTP 503 sin llamar al servidor real. El servicio recibe un cliente HTTP como dependencia y la prueba espera que la consulta genere una excepción. Para las pruebas de almacenamiento se utilizan objetos simulados que permiten comprobar los resultados sin escribir en los datos reales de Android.

### Resultado de las pruebas

La ejecución registrada obtuvo 38 pruebas superadas en 1 minuto y 7 segundos (`+38: All tests passed!`). El análisis estático detectó dos advertencias `must_be_immutable` en los auxiliares de pruebas. Se ajustó la estructura de estos auxiliares sin desactivar la regla de análisis. La ejecución registrada corresponde a la versión anterior al ajuste.

### Referencias técnicas

1. Flutter. (s. f.). *Testing Flutter apps*. https://docs.flutter.dev/testing/overview
2. Flutter. (s. f.). *An introduction to unit testing*. https://docs.flutter.dev/cookbook/testing/unit/introduction
3. Flutter. (s. f.). *An introduction to widget testing*. https://docs.flutter.dev/cookbook/testing/widget/introduction

## Colaboración

El proyecto se encuentra en un repositorio público de GitHub. El desarrollo funcional individual se completó en el commit [`f6ee1e9`](https://github.com/enicolalde-hash/AI1_DesarrolloMovil_EduardoNicolalde/commit/f6ee1e9).

Colaboradores con acceso confirmado: [andresleto2014](https://github.com/andresleto2014) y [robos-del](https://github.com/robos-del).

Los aportes se gestionan mediante ramas independientes y Pull Requests. Las revisiones y los cambios incorporados pueden consultarse en el [historial de Pull Requests](https://github.com/enicolalde-hash/AI1_DesarrolloMovil_EduardoNicolalde/pulls?q=is%3Apr).

## Uso de IA

Se utilizó ChatGPT como herramienta de apoyo para organizar la arquitectura del proyecto, realizar consultas sobre Dart y Flutter, conocer librerías y paquetes, generar ejemplos, archivos de código y pruebas, resolver errores y orientar la documentación.

Los cambios se incorporaron y validaron de forma progresiva mediante Visual Studio Code y el emulador Android. Los avances se registraron con GitHub Desktop. La declaración de uso de IA del informe de evidencias complementará este resumen.

## Enlaces de entrega

- [Repositorio público de RumboEC](https://github.com/enicolalde-hash/AI1_DesarrolloMovil_EduardoNicolalde)
- [Historial de commits](https://github.com/enicolalde-hash/AI1_DesarrolloMovil_EduardoNicolalde/commits/main/)
- [Releases del repositorio](https://github.com/enicolalde-hash/AI1_DesarrolloMovil_EduardoNicolalde/releases) — sección de distribución de la aplicación. APK aún no confirmada como publicada.
