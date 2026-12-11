# Validación técnica de RumboEC

La validación se realizó en Windows con Flutter y el emulador Android `Medium_Phone_API_37.0`. El alcance funcional comprende seis pantallas, consumo REST, almacenamiento local y dos temas visuales.

## Entorno de desarrollo

| Componente | Versión |
|---|---|
| Flutter | 3.50.1 (stable) |
| Dart | 3.14.0 |
| DevTools | 2.61.0 |

## Verificación funcional

| Requisito | Resultado registrado |
|---|---|
| R1. Navegación | Seis pantallas con navegación y transferencia de objetos entre vistas. |
| R2. API REST | Consulta de 250 países y territorios durante las pruebas. |
| R3. Modelos | Conversión JSON y tratamiento de valores opcionales mediante `Country` y `TravelEntry`. |
| R4. Listas dinámicas | Tarjetas de países, búsqueda, filtros y listas de favoritos y viajes. |
| R5. Carga y error | Indicador de carga, mensaje de error y reintento implementados. El error HTTP 503 se cubre en una prueba automatizada. |
| R6. Persistencia | Recuperación de favoritos y registros de viaje después de cerrar y volver a abrir la aplicación. |
| R7. Formulario | Registro de viajes con dos reglas de longitud verificadas por pruebas de widgets. |
| R8. Organización | Seis pantallas dentro del límite de 250 líneas. |

Las capturas del funcionamiento de la aplicación se encuentran en [el README](../README.md#capturas-de-la-aplicación). Los resultados manuales descritos corresponden a las comprobaciones realizadas en Android; no representan una certificación de todos los escenarios de ejecución.

## Tamaño de las pantallas

| Archivo | Líneas |
|---|---:|
| `countries_screen.dart` | 178 |
| `country_detail_screen.dart` | 181 |
| `favorites_screen.dart` | 193 |
| `home_screen.dart` | 148 |
| `journal_form_screen.dart` | 206 |
| `journal_screen.dart` | 177 |
| **Total** | **1083** |

## Pruebas automatizadas y análisis estático

| Comprobación | Resultado registrado |
|---|---|
| `flutter test` | 38 pruebas superadas; 0 fallidas. |
| Duración de las pruebas | 1 min 7 s. |
| `flutter analyze` | 2 advertencias `must_be_immutable` antes de la corrección. |
| Duración del análisis | 18,7 s. |

Las advertencias correspondían a `JournalTestPreferences` y `ThemeTestPreferences`. Se ajustaron los auxiliares de pruebas para almacenar los indicadores de error simulado en un mapa declarado `final`, manteniendo su interfaz de lectura y escritura. No se modificó la lógica de producción ni se desactivó la regla de análisis. Los resultados de la tabla corresponden a la ejecución previa a este ajuste; no se dispone aquí de un resultado posterior.

Para reproducir las comprobaciones desde la raíz del proyecto:

```powershell
flutter --version
flutter analyze
flutter test
Get-ChildItem .\lib\screens\*.dart | ForEach-Object { [PSCustomObject]@{ Archivo = $_.Name; Lineas = (Get-Content $_.FullName).Count } }
```

## Incidencia durante el desarrollo

Al incorporar las pruebas de favoritos, Flutter informó que no encontraba el método `main()` en `favorites_controller_test.dart`. Mediante `Get-Item` y `Get-Content` en PowerShell se comprobó que el archivo tenía un byte y estaba prácticamente vacío. Se reemplazó el archivo por su contenido completo y la nueva ejecución de `flutter test` obtuvo 16 pruebas superadas. Esta comprobación permitió identificar un problema de guardado del archivo, en lugar de atribuirlo a las dependencias o a la lógica de favoritos.
