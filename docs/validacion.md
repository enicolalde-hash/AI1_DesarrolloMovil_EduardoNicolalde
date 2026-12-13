# Validación técnica de RumboEC

La validación se realizó en Windows con Flutter 3.50.1, Dart 3.14.0 y el emulador Android `Medium_Phone_API_37.0`. El alcance funcional comprende seis pantallas, consumo REST, almacenamiento local y dos temas visuales.

## Verificación funcional

| Requisito | Resultado registrado |
|---|---|
| R1. Navegación | Seis pantallas con navegación y transferencia de objetos entre vistas. |
| R2. API REST | Consulta de 250 países y territorios durante las pruebas. |
| R3. Modelos | Conversión JSON y tratamiento de valores opcionales mediante `Country` y `TravelEntry`. |
| R4. Listas dinámicas | Tarjetas de países, búsqueda, filtros y listas de favoritos y viajes. |
| R5. Carga y error | Indicador de carga, mensaje de error y reintento implementados en main; error HTTP 503 cubierto mediante prueba automatizada. Las capturas manuales de carga, error y recuperación corresponden a la rama de la aportación de Robinson. |
| R6. Persistencia | Recuperación de favoritos, registros de viaje y tema después de cerrar y volver a abrir la aplicación en main. |
| R7. Formulario | Dos reglas de longitud verificadas mediante pruebas de widgets y captura del formulario inválido en main. |
| R8. Organización | Seis pantallas de la versión distribuida dentro del límite de 250 líneas. |

[Capturas de la aplicación](../README.md#capturas-de-la-aplicación) · [Registro de evidencias](evidencias/README.md)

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

El 12/12/2026, antes de integrar la identidad visual de Android, se ejecutaron las comprobaciones en `main` sincronizada con `origin/main`.

| Comprobación | Resultado |
|---|---|
| `flutter analyze` | No issues found! (4,5 s) |
| `flutter test` | +38: All tests passed! (10 s) |
| Evidencia | [E89](evidencias/rumboec/E89_20261212-220837.png) |

En una ejecución anterior se habían superado las 38 pruebas en 1 min 7 s, con dos avisos `must_be_immutable` en `JournalTestPreferences` y `ThemeTestPreferences`. Se corrigieron los auxiliares de pruebas mediante un mapa declarado `final`, sin desactivar la regla de análisis. La ejecución del 12 de diciembre confirma que la corrección quedó validada.

Posteriormente se probó el icono en Android y se compiló la APK de la versión v1.0.0, publicada en el commit [`6d47953`](https://github.com/enicolalde-hash/AI1_DesarrolloMovil_EduardoNicolalde/commit/6d4795343843e1e48713f328ce3e4a9515166599). La publicación y la disponibilidad del archivo se verificaron en [GitHub Releases](https://github.com/enicolalde-hash/AI1_DesarrolloMovil_EduardoNicolalde/releases/tag/v1.0.0). La ejecución automatizada documentada en E89 es anterior al cambio de recursos gráficos; no se afirma una nueva ejecución de esas pruebas sobre el commit de distribución.

Para reproducir las comprobaciones desde la raíz del proyecto:

```powershell
flutter --version
flutter analyze
flutter test
Get-ChildItem .\lib\screens\*.dart | ForEach-Object { [PSCustomObject]@{ Archivo = $_.Name; Lineas = (Get-Content $_.FullName).Count } }
```

## Incidencias durante el desarrollo

Al incorporar las pruebas de favoritos, Flutter informó que no encontraba el método `main()` en `favorites_controller_test.dart`. Mediante `Get-Item` y `Get-Content` en PowerShell se comprobó que el archivo tenía un byte y estaba prácticamente vacío. Se reemplazó por su contenido completo y la ejecución obtuvo 16 pruebas superadas.

Durante la colaboración se configuró una regla de protección de `main`. La restricción de actualizaciones impedía incluso la fusión de un PR individual. Se retiró esa restricción específica manteniendo el requerimiento de PR, el bloqueo de force push, la protección contra eliminación y la resolución de conversaciones de revisión. La regla permanece activa. Las solicitudes de los colaboradores continúan pendientes de los cambios solicitados. [Regla de protección](https://github.com/enicolalde-hash/AI1_DesarrolloMovil_EduardoNicolalde/rules/29256069).

## Evidencias de colaboración

Los resultados de las pruebas ejecutadas en las ramas de los colaboradores no representan una validación de cambios ya fusionados. El detalle y los enlaces están disponibles en el [registro de evidencias](evidencias/README.md).
