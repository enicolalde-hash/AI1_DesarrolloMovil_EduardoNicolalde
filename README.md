# RumboEC | Explora el mundo desde Ecuador

![Icono de RumboEC](android/app/src/main/res/mipmap-xxxhdpi/ic_launcher.png)

Aplicación móvil para conocer países y territorios, guardar destinos favoritos y llevar una bitácora de los lugares visitados o por visitar. Incluye modo claro y oscuro y permite recuperar la información guardada localmente, incluso sin conexión a Internet.

**Versión Android disponible:** [RumboEC v1.0.0](https://github.com/enicolalde-hash/AI1_DesarrolloMovil_EduardoNicolalde/releases/tag/v1.0.0) · [Descargar APK](https://github.com/enicolalde-hash/AI1_DesarrolloMovil_EduardoNicolalde/releases/download/v1.0.0/RumboEC-v1.0.0.apk)

## Autor y colaboradores

| Dato | Información |
|---|---|
| Estudiante | Eduardo Enrique Nicolalde Reinoso |
| GitHub | [enicolalde-hash](https://github.com/enicolalde-hash) |
| Institución | Universidad Ecotec |
| Asignatura | Programación para Dispositivos Móviles (Programación IV) |
| Docente | Gregorio Cruz |
| Actividad | Actividad Integradora |
| Colaboradores | [Estalin34](https://github.com/Estalin34) y [robsuarezes-del](https://github.com/robsuarezes-del) |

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

- Consulta de países y territorios mediante una API REST compatible con REST Countries v3.1. Durante las pruebas se recuperaron 250 destinos.
- Búsqueda por nombre, código o capital y filtrado por región.
- Detalle del destino con bandera, capital, población, idiomas y monedas, incluida una referencia a si el dólar estadounidense figura entre las monedas registradas del país o territorio.
- Gestión de favoritos con consulta local. Las imágenes de las banderas pueden requerir conexión a Internet.
- Bitácora de viajes con creación, consulta, edición, cambio de estado y eliminación previa confirmación.
- Formulario con dos reglas de validación: destino de 3 a 60 caracteres y notas de 10 a 300 caracteres, descontando espacios al inicio y al final.
- Persistencia de favoritos, registros de viaje y preferencia de tema mediante almacenamiento local.
- Indicadores de carga, mensajes de error y opción de reintentar las consultas.
- Modo claro y oscuro, icono personalizado y nombre visible de RumboEC en Android.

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

Las seis pantallas de la versión publicada tienen entre 148 y 206 líneas de código, dentro del límite de 250 líneas establecido para la actividad.

## Tecnologías y paquetes

| Tecnología o paquete | Uso |
|---|---|
| Flutter 3.50.1 y Dart 3.14.0 (SDK requerido: ^3.14.0) | Desarrollo móvil, asincronía y null safety |
| `material_ui: ^1.1.0` | Componentes de interfaz |
| `http: ^1.6.0` | Peticiones HTTP y simulación de respuestas en las pruebas |
| `shared_preferences: ^2.5.6` | Almacenamiento de datos y preferencias locales |
| `flutter_test` | Pruebas unitarias y de widgets |
| `flutter_lints: ^6.0.0` | Análisis estático |
| Visual Studio Code | Desarrollo y depuración |
| Git y GitHub Desktop | Control de versiones y colaboración |

### API utilizada

El archivo `lib/services/country_service.dart` realiza una consulta HTTPS a la instancia `restcountries.conventus.de`, compatible con REST Countries v3.1. El parámetro `fields` permite solicitar únicamente los campos necesarios para la aplicación.

```text
https://restcountries.conventus.de/v3.1/all?fields=cca3,name,translations,capital,region,subregion,population,flags,languages,currencies
```

La consulta se ejecuta de forma asíncrona, con un tiempo máximo de respuesta de 15 segundos. El servicio comprueba el estado HTTP 200, decodifica el contenido en UTF-8 y transforma los datos JSON en objetos `Country`. El explorador depende de la conexión y la disponibilidad de la API; los registros locales son independientes de ese servicio.

## Clonar y ejecutar

Requisitos: Flutter con una versión de Dart compatible con `pubspec.yaml`, Android SDK y un emulador o dispositivo Android. El entorno utilizado durante el desarrollo fue Windows.

Desde GitHub Desktop, seleccionar **File → Clone repository → URL**, ingresar la dirección del repositorio y abrir la carpeta clonada en Visual Studio Code.

También se puede utilizar la terminal:

```bash
git clone https://github.com/enicolalde-hash/AI1_DesarrolloMovil_EduardoNicolalde.git
cd AI1_DesarrolloMovil_EduardoNicolalde
flutter pub get
flutter devices
flutter run
```

Para iniciar el emulador utilizado durante el desarrollo, si está configurado en el equipo:

```powershell
flutter emulators --launch Medium_Phone_API_37.0
flutter devices
flutter run -d emulator-5554
```

El identificador del dispositivo puede variar; debe comprobarse con `flutter devices`.

### Validar y compilar

```bash
flutter analyze
flutter test
flutter build apk --release
```

La APK se genera en `build/app/outputs/flutter-apk/app-release.apk`.

## Investigación aplicada: pruebas automatizadas

El tema investigado es el uso de pruebas unitarias y de widgets con Flutter. Las pruebas se incorporaron de manera progresiva para comprobar que los cambios realizados no afectaran las funcionalidades anteriores.

### Aplicación en el proyecto

Las pruebas unitarias permiten verificar los modelos, la consulta REST, la búsqueda, los filtros y la lógica de almacenamiento. Las pruebas de widgets comprueban el comportamiento de componentes de la interfaz, incluyendo las validaciones del formulario. El paquete `flutter_test` está configurado en `dev_dependencies` del archivo `pubspec.yaml`.

### Fragmento de código aplicado

Archivo: [`test/country_service_test.dart`](test/country_service_test.dart).

```dart
final client = MockClient((request) async {
  return http.Response('Servicio no disponible', 503);
});
addTearDown(client.close);
final service = CountryService(client: client);
await expectLater(service.fetchCountries(), throwsA(isA<Exception>()));
```

Este fragmento simula una respuesta HTTP 503 sin consultar al servidor real. `MockClient` permite controlar la respuesta y comprobar que `CountryService` maneje el error mediante una excepción. De esta forma se puede reproducir el escenario aunque la API esté disponible en el momento de ejecutar las pruebas.

### Resultados de validación

El 12 de diciembre de 2026 se registraron los siguientes resultados en la rama `main`, antes de incorporar los recursos gráficos del icono:

| Comprobación | Resultado |
|---|---|
| `flutter analyze` | No issues found! (4,5 segundos) |
| `flutter test` | 38 pruebas superadas, 0 fallidas (10 segundos) |
| Formulario | Validación del destino y de las notas |
| Persistencia | Favoritos, bitácora y modo oscuro conservados al volver a abrir la aplicación |
| Pantallas | Seis pantallas con menos de 250 líneas cada una |

Las dos advertencias de análisis detectadas en una etapa anterior, relacionadas con `must_be_immutable`, fueron corregidas en los auxiliares de pruebas sin desactivar la regla de análisis. El [registro técnico de desarrollo](docs/validacion.md) reúne los resultados históricos y la validación posterior del 12 de diciembre.

Posteriormente, se incorporó la identidad visual de Android, se verificó su presentación en el emulador y se compiló la versión de distribución v1.0.0. La publicación corresponde al commit [`6d47953`](https://github.com/enicolalde-hash/AI1_DesarrolloMovil_EduardoNicolalde/commit/6d4795343843e1e48713f328ce3e4a9515166599).

### Referencias técnicas

- Flutter. (s. f.). *An introduction to unit testing*. https://docs.flutter.dev/cookbook/testing/unit/introduction
- Flutter. (s. f.). *An introduction to widget testing*. https://docs.flutter.dev/cookbook/testing/widget/introduction
- Flutter. (s. f.). *Testing Flutter apps*. https://docs.flutter.dev/testing/overview

## Colaboración en GitHub

El trabajo colaborativo se organizó en Issues, ramas independientes y Pull Requests. Cada aporte tuvo un alcance definido y se validó antes de solicitar su integración. La rama `main` de RumboEC mantiene una [regla de protección activa](https://github.com/enicolalde-hash/AI1_DesarrolloMovil_EduardoNicolalde/rules/29256069) que exige Pull Requests, impide eliminaciones y force pushes y requiere resolver las conversaciones de revisión antes de fusionar.

### Aportaciones realizadas a otros proyectos

| Proyecto | Tipo de mejora | Issue | Pull Request | Commits | Archivos modificados |
|---|---|---|---|---:|---:|
| [Mi Tienda — Estalin34](https://github.com/Estalin34/IntegrativeActivityd1) | Funcional | [#2](https://github.com/Estalin34/IntegrativeActivityd1/issues/2) | [#4](https://github.com/Estalin34/IntegrativeActivityd1/pull/4) | 3 | 5 |
| [SuarezNet — robsuarezes-del](https://github.com/robsuarezes-del/TecnoServicios) | Calidad | [#3](https://github.com/robsuarezes-del/TecnoServicios/issues/3) | [#4](https://github.com/robsuarezes-del/TecnoServicios/pull/4) | 4 | 10 |

#### Mi Tienda: ordenamiento de productos

El catálogo original permitía consultar y buscar productos, pero no ofrecía una opción de ordenamiento por precio o calificación. La mejora implementada permite ordenar de menor a mayor precio, de mayor a menor precio, por mejor calificación o recuperar el orden original. También muestra la calificación en las tarjetas y separa el selector y la lógica de ordenamiento en componentes propios.

La aportación se desarrolló en `feature/enicolalde-hash-ordenamiento`, sin incorporar nuevas dependencias ni cambiar el propósito de la aplicación. Se comprobaron los resultados en el emulador Android y mediante pruebas automatizadas: `flutter analyze` sin observaciones y `flutter test` con 9 pruebas superadas.

**Estado al 12/12/2026:** el [PR #4](https://github.com/Estalin34/IntegrativeActivityd1/pull/4) está abierto, vinculado al Issue #2 y con revisión solicitada a Estalin34. Los tres commits se encuentran publicados. No se registran conflictos de fusión, comentarios de revisión, aprobación ni merge al corte documentado. Las capturas del catálogo antes y después y el resultado de las pruebas se conservan en el [registro de evidencias de Mi Tienda](docs/evidencias/README.md#aportación-a-mi-tienda).

#### SuarezNet: pruebas automatizadas y calidad del código

En la versión inicial, la prueba predeterminada de Flutter no correspondía a la interfaz real y fallaba. También se detectaron avisos relacionados con componentes obsoletos. La mejora reemplaza esa prueba, incorpora comprobaciones del registro, almacenamiento, consulta y cambio de estado de las solicitudes, y actualiza los componentes señalados por el análisis estático.

Los cambios se realizaron en `fix/enicolalde-hash-pruebas`. Se mantuvo el flujo de soporte existente y no se incorporaron nuevas dependencias. En Android se verificó el registro de una solicitud, su recuperación mediante consulta y el cambio de estado de Pendiente a En proceso. El resultado fue `flutter analyze` sin observaciones y `flutter test` con 10 pruebas superadas.

**Estado al 12/12/2026:** el [PR #4](https://github.com/robsuarezes-del/TecnoServicios/pull/4) está abierto, vinculado al Issue #3 y con revisión solicitada a robsuarezes-del. Los cuatro commits se encuentran publicados. No se registran conflictos de fusión, comentarios de revisión, aprobación ni merge al corte documentado. Las capturas antes y después y las validaciones están en el [registro de evidencias de SuarezNet](docs/evidencias/README.md#aportación-a-suareznet).

En los dos proyectos se completaron la implementación, las pruebas y el envío de los cambios mediante PR. La aprobación e integración corresponden a los propietarios de los repositorios; por esa razón, estas aportaciones se documentan como desarrolladas y enviadas, no como fusionadas.

### Aportaciones recibidas en RumboEC

| Colaborador | Mejora propuesta | Issue | Pull Request | Estado al 12/12/2026 |
|---|---|---|---|---|
| [Estalin34](https://github.com/Estalin34) | Rediseño de la pantalla principal | [#2](https://github.com/enicolalde-hash/AI1_DesarrolloMovil_EduardoNicolalde/issues/2) | [#1](https://github.com/enicolalde-hash/AI1_DesarrolloMovil_EduardoNicolalde/pull/1) | Cambios solicitados; no fusionado |
| [robsuarezes-del](https://github.com/robsuarezes-del) | Botón de actualización de países | [#4](https://github.com/enicolalde-hash/AI1_DesarrolloMovil_EduardoNicolalde/issues/4) | [#3](https://github.com/enicolalde-hash/AI1_DesarrolloMovil_EduardoNicolalde/pull/3) | Cambios solicitados; no fusionado |

#### Estalin34: rediseño del inicio

La propuesta incorpora un encabezado con degradado, modifica las tarjetas de navegación y agrega un mensaje final. Se revisó el funcionamiento de ambos temas, la navegación hacia el explorador y la recuperación de favoritos y registros de viaje. En la rama de la aportación se registraron 38 pruebas superadas y análisis estático sin observaciones.

Durante la revisión se identificó que `home_screen.dart` pasó de 148 a 278 líneas, superando el máximo de 250 de la actividad. Se publicaron dos observaciones sobre la separación de la tarjeta y el mensaje inferior en componentes reutilizables. También se solicitó completar los tres commits, vincular el Issue #2 y documentar el cambio con capturas antes y después.

La [revisión formal](https://github.com/enicolalde-hash/AI1_DesarrolloMovil_EduardoNicolalde/pull/1#pullrequestreview-6302350930) del 11/12/2026 registra la solicitud de cambios. El PR tiene un commit y continúa abierto; las correcciones y la integración están pendientes. Véanse las [evidencias de la revisión de Estalin](docs/evidencias/README.md#revisión-de-la-aportación-de-estalin).

#### robsuarezes-del: actualización del explorador

La propuesta agrega un botón que vuelve a consultar los países desde la pantalla de exploración, sin regresar al inicio. Se comprobaron la actualización de 250 destinos, la conservación de la búsqueda Ecuador, el filtro América (56 de 250 destinos), el indicador de carga, el mensaje de error en modo avión y la recuperación al restablecer Internet. Se comprobó además la presentación en modo oscuro. La rama obtuvo 38 pruebas superadas y análisis estático sin observaciones; `countries_screen.dart` contiene 220 líneas.

Se registraron dos observaciones técnicas: controlar las solicitudes simultáneas durante la carga y conservar los filtros al recuperar la conexión. El reinicio de los filtros con Reintentar ya existía antes de esta aportación. Se solicitó también completar los tres commits, vincular el Issue #4, adjuntar las capturas del antes y después y revisar el formato de la rama.

La [revisión formal](https://github.com/enicolalde-hash/AI1_DesarrolloMovil_EduardoNicolalde/pull/3#pullrequestreview-6315658605) del 12/12/2026 registra la solicitud de cambios. El PR tiene un commit y continúa abierto; las correcciones y la integración están pendientes. Véanse las [evidencias de la revisión de Robinson](docs/evidencias/README.md#revisión-de-la-aportación-de-robinson).

Las dos aportaciones recibidas fueron revisadas funcional y técnicamente. Se solicitaron cambios antes de aprobarlas para respetar los criterios de organización, documentación y control de versiones de la actividad. Ninguna forma parte de la versión v1.0.0 publicada.

### Mantenimiento individual

El [PR #5](https://github.com/enicolalde-hash/AI1_DesarrolloMovil_EduardoNicolalde/pull/5), correspondiente al icono y nombre de Android, fue integrado por el propietario como cambio individual, sin aprobación externa. No se contabiliza como una de las colaboraciones con los compañeros.

### Evidencias y alcance del cierre

El [registro de evidencias](docs/evidencias/README.md) reúne capturas y enlaces verificables del desarrollo, las aportaciones, las revisiones y la distribución Android. Las evidencias corresponden a las ramas y fechas indicadas; no se presentan como pruebas de cambios que todavía no se han integrado a `main`.

## Declaración de uso de IA

Se utilizó ChatGPT como herramienta de apoyo durante el desarrollo del proyecto, principalmente para realizar consultas sobre Dart y Flutter, conocer librerías y paquetes, comprender errores de programación, analizar posibles soluciones y orientar las pruebas de funcionamiento. También se revisaron e incorporaron ejemplos y fragmentos de código y pruebas sugeridos por la herramienta. En las revisiones de los Pull Requests, el apoyo se centró en interpretar los cambios del código y orientar las observaciones técnicas y su redacción. Además, se utilizó IA como apoyo en la documentación y para generar el icono de RumboEC con un estilo manuscrito.

Durante el desarrollo se realizaron ajustes, configuraciones y validaciones de manera progresiva mediante Visual Studio Code, PowerShell y el emulador Android. Cada avance fue registrado mediante GitHub Desktop, comprobando el funcionamiento de las funcionalidades implementadas y corrigiendo los inconvenientes encontrados.

El detalle del apoyo recibido y de las comprobaciones realizadas se incluye en la declaración de uso de IA del informe académico.

## Enlaces de entrega

- [Repositorio público de RumboEC](https://github.com/enicolalde-hash/AI1_DesarrolloMovil_EduardoNicolalde)
- [Registro de evidencias](docs/evidencias/README.md)
- [Historial de commits](https://github.com/enicolalde-hash/AI1_DesarrolloMovil_EduardoNicolalde/commits/main/)
- [Issues](https://github.com/enicolalde-hash/AI1_DesarrolloMovil_EduardoNicolalde/issues)
- [Pull Requests](https://github.com/enicolalde-hash/AI1_DesarrolloMovil_EduardoNicolalde/pulls?q=is%3Apr)
- [Release RumboEC v1.0.0](https://github.com/enicolalde-hash/AI1_DesarrolloMovil_EduardoNicolalde/releases/tag/v1.0.0)
- [Descarga directa de RumboEC-v1.0.0.apk](https://github.com/enicolalde-hash/AI1_DesarrolloMovil_EduardoNicolalde/releases/download/v1.0.0/RumboEC-v1.0.0.apk)

Para instalar la versión académica de Android, descargar la APK desde GitHub Releases y abrirla en un dispositivo Android compatible. Si el dispositivo lo requiere, autorizar la instalación desde la fuente utilizada.
