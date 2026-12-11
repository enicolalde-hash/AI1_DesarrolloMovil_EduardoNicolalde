# RumboEC | Explora el mundo desde Ecuador

Aplicación móvil para conocer países y territorios, guardar destinos favoritos y llevar una bitácora de los viajes realizados o por realizar. Incluye modo claro y oscuro y permite consultar los datos guardados sin conexión.

## 2. Autor y equipo

| Dato | Información |
|---|---|
| Estudiante | Eduardo Enrique Nicolalde Reinoso |
| GitHub | [enicolalde-hash](https://github.com/enicolalde-hash) |
| Institución | Universidad Ecotec |
| Asignatura | Programación para Dispositivos Móviles (Programación IV) |
| Docente | Gregorio Cruz |
| Actividad | Actividad Integradora |
| Colaboradores previstos para el equipo | [andresleto2014](https://github.com/andresleto2014), [robos-del](https://github.com/robos-del) |

Los usuarios indicados tienen acceso aceptado al repositorio. La identificación completa del equipo y la rotación de mejoras se confirmarán antes de la entrega.

## 3. Capturas de la aplicación

Capturas reales del emulador Android durante el desarrollo. Se recortó únicamente el entorno exterior de la ventana para presentar la aplicación. Algunas corresponden a commits anteriores al cierre funcional.

| Inicio claro | Inicio oscuro | Explorador |
|:---:|:---:|:---:|
| ![Inicio claro](docs/capturas/inicio-claro.png) | ![Inicio oscuro](docs/capturas/inicio-oscuro.png) | ![Busqueda por capital Quito](docs/capturas/explorador-busqueda.png) |

| Detalle de país | Mis destinos | Mi bitácora |
|:---:|:---:|:---:|
| ![Detalle de Argentina](docs/capturas/detalle-argentina.png) | ![Favoritos](docs/capturas/favoritos.png) | ![Bitácora](docs/capturas/bitacora.png) |

| Formulario de registro | Acciones de la bitácora |
|:---:|:---:|
| ![Formulario](docs/capturas/formulario.png) | ![Menu de acciones](docs/capturas/acciones-bitacora.png) |

## 4. Funcionalidades implementadas

- Consulta de países y territorios mediante una API REST compatible con REST Countries v3.1. Durante las pruebas del proyecto se recuperaron 250 destinos.
- Búsqueda por nombre, código o capital y filtrado por región.
- Detalle con bandera, capital, población, idiomas y monedas; referencia al USD desde Ecuador. La información monetaria no sustituye recomendaciones de viaje ni confirma aceptación comercial del dólar.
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

Al cierre funcional, las seis pantallas registraron entre 148 y 206 líneas tras la validación local. El registro de calidad se encuentra en [docs/validacion.md](docs/validacion.md).

## 5. Tecnologías y paquetes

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

## 6. Clonar y ejecutar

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

## 7. Investigación aplicada: pruebas automatizadas

**Tema propuesto para validar con el equipo:** pruebas unitarias y de widgets con Flutter. El enunciado exige al menos tres pruebas unitarias y una de widget. El repositorio incluye pruebas de modelos, consumo REST, filtros, favoritos, bitácora, formularios y tema visual.

### Problema que se investiga

Las modificaciones de una pantalla o servicio pueden afectar otras partes de la aplicación. Las pruebas permiten comprobar comportamientos concretos sin repetir manualmente todas las operaciones. `flutter_test` ya está declarado en `dev_dependencies`, y las pruebas se ejecutan con `flutter test`.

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

La ejecución compartida por el estudiante al cierre funcional registró 38 pruebas superadas (`+38: All tests passed!`). El análisis estático informó dos advertencias `must_be_immutable` en los auxiliares de pruebas; la corrección se incorpora en esta actualización y queda pendiente repetir `flutter analyze` y `flutter test`.

### Fuentes para la lectura y síntesis personal

1. Flutter. (s. f.). *Testing Flutter apps*. https://docs.flutter.dev/testing/overview
2. Flutter. (s. f.). *An introduction to unit testing*. https://docs.flutter.dev/cookbook/testing/unit/introduction
3. Flutter. (s. f.). *An introduction to widget testing*. https://docs.flutter.dev/cookbook/testing/widget/introduction

**Pendiente del autor antes de la entrega:** leer las tres fuentes, confirmar que el tema no se repite en el equipo, escribir con sus palabras qué aprendió al comparar las pruebas unitarias y de widgets, explicar la dificultad del archivo de prueba vacío y su solución, y comprobar nuevamente los resultados tras corregir las advertencias del análisis estático. Las fuentes anteriores son sugerencias verificadas para realizar la investigación personal; no se afirma que el estudiante ya las leyó.

## 8. Colaboración

El repositorio es público y tiene colaboradores aceptados. El desarrollo funcional propio llegó al commit `f6ee1e9`, con 17 commits publicados. Los aportes se realizarán en ramas independientes y deberán quedar vinculados a Issues.

| PR recibido | Autor | Mejora | Estado |
|---|---|---|---|
| Pendiente | Por confirmar | Mejora funcional | Por recibir y revisar |
| Pendiente | Por confirmar | Mejora de calidad | Por recibir y revisar |

Se incorporarán los enlaces y resultados reales después de la revisión y fusión por el propietario. No se registra ningún PR como realizado sin evidencia.

## 9. Uso de IA

Se utilizó ChatGPT como herramienta de apoyo para organizar la arquitectura del proyecto, realizar consultas sobre Dart y Flutter, conocer librerías y paquetes, revisar ejemplos y propuestas de código (incluidos archivos Dart y pruebas), resolver errores y orientar las pruebas y la documentación.

Los cambios, incluidos los archivos de actualización preparados con asistencia, se incorporaron y validaron de forma progresiva mediante Visual Studio Code y el emulador Android, registrando cada avance con GitHub Desktop.

La declaración final detallará las partes asistidas, los prompts, las modificaciones personales y los archivos o commits correspondientes. El estudiante la completará y firmará en el informe PDF. Los comentarios de revisión de los PR de compañeros serán propios.

## 10. Enlaces de entrega

- [Repositorio público de RumboEC](https://github.com/enicolalde-hash/AI1_DesarrolloMovil_EduardoNicolalde)
- [Historial de commits](https://github.com/enicolalde-hash/AI1_DesarrolloMovil_EduardoNicolalde/commits/main/)
- [Releases del repositorio](https://github.com/enicolalde-hash/AI1_DesarrolloMovil_EduardoNicolalde/releases) — APK pendiente de generar y publicar tras las validaciones y la colaboración.
- Video demostrativo: pendiente, si se utiliza como evidencia complementaria.
