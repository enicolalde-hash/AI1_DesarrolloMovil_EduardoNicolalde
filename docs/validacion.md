# Registro de validación de RumboEC

Base funcional: commit `f6ee1e9` (17 commits publicados).

## Evidencias disponibles

| Requisito | Verificación registrada | Estado |
|---|---|---|
| R1 | Inicio, explorador, detalle, favoritos, bitácora y formulario | Funcional |
| R2 | Consulta REST con 250 destinos en el emulador | Funcional |
| R3 | Country.fromJson, TravelEntry.fromJson/toJson y tratamiento de valores opcionales | Implementado |
| R4 | Listados con tarjetas personalizadas, búsqueda y filtros | Funcional |
| R5 | Indicador de carga, mensaje de error y reintento en el código | Pendiente evidencia visual de error y reintento |
| R6 | Favoritos y bitácora recuperados después de cerrar y abrir | Validado por el estudiante |
| R7 | Formulario y registros creados con ambos estados | Falta captura de campos inválidos |
| R8 | Seis pantallas por debajo de 250 líneas | Medición registrada; dos advertencias detectadas, corrección pendiente de verificar |

## Medición de líneas compartida por el estudiante

| Pantalla | Líneas |
|---|---:|
| countries_screen.dart | 178 |
| country_detail_screen.dart | 181 |
| favorites_screen.dart | 193 |
| home_screen.dart | 148 |
| journal_form_screen.dart | 206 |
| journal_screen.dart | 177 |
| Total | 1083 |

## Resultados registrados y nueva validación

```powershell
flutter --version
flutter analyze
flutter test
Get-ChildItem .\lib\screens\*.dart | ForEach-Object { [PSCustomObject]@{ Archivo = $_.Name; Lineas = (Get-Content $_.FullName).Count } }
```

- Entorno comprobado: Flutter 3.50.1 (stable), Dart 3.14.0 y DevTools 2.61.0.
- Resultado de `flutter analyze` antes de la corrección: dos advertencias `must_be_immutable` en `JournalTestPreferences` y `ThemeTestPreferences` (18,7 segundos).
- Resultado de `flutter test` antes de la corrección: 38 pruebas superadas (`+38: All tests passed!`, 1 min 7 s).
- Captura del historial: commit `984c91c`, con 18 commits publicados. La captura de terminal no identifica el hash exacto de la ejecución de las pruebas.
- Nueva validación tras esta actualización: pendiente de ejecutar `flutter analyze` y `flutter test`.
- Resultado de compilación APK: pendiente.

La corrección conserva los indicadores de fallos simulados mediante propiedades que delegan en un mapa declarado `final`. Se mantienen las operaciones de lectura y escritura, así como la forma de configurar los fallos desde las pruebas. No se modifica el código de producción ni se desactiva la regla de análisis.

## Validación manual pendiente

- [ ] Abrir el explorador sin Internet, capturar el mensaje de error y el botón Reintentar.
- [ ] Restablecer Internet, pulsar Reintentar y capturar la recuperación del listado. Capturar el indicador de carga cuando sea visible.
- [ ] Abrir el formulario de bitácora e intentar guardar sin completar destino y notas; capturar ambos mensajes de validación.
- [ ] En modo oscuro, revisar explorador, filtros, detalle, favoritos, bitácora, formulario y diálogo de eliminación.
- [ ] Cerrar y abrir la aplicación, comprobar que conserva el tema oscuro y volver a modo claro.
- [ ] Sin Internet, consultar los favoritos y la bitácora recuperados de almacenamiento local. Las banderas no almacenadas en caché pueden no aparecer.
- [ ] Comprobar la conservación de la edición, el cambio de estado y la eliminación de los viajes después de reiniciar.

## Dificultad técnica ya documentada

Durante el commit 11, la prueba `favorites_controller_test.dart` no podía cargarse porque no se encontraba `main()`. PowerShell confirmó que el archivo medía un byte y estaba prácticamente vacío. Se reemplazó por el archivo completo y después `flutter test` informó `+16: All tests passed!`.

El estudiante deberá explicar con sus propias palabras cómo diagnosticó el problema y qué aprendió. Este incidente no reemplaza la investigación de un conflicto de merge o de una regla de protección de `main` requerida para la colaboración.

## Control de cierre académico

- [ ] Confirmar equipo de tres, rotación de mejoras, tema de aplicación e investigación con el docente.
- [ ] Dos Issues en repositorios ajenos; dos PR aportados, al menos tres commits por PR, con descripción y capturas antes/después, vinculados al Issue.
- [ ] Dos PR recibidos de compañeros, dos comentarios de revisión propios por PR y merge documentado.
- [ ] Capturas de Insights → Contributors y Network; historial de commits.
- [ ] Documentar conflicto real de merge o protección de main.
- [ ] Completar README con resultados, autores, enlaces y síntesis personal de investigación.
- [ ] APK en Releases o video de 2–3 minutos.
- [ ] Informe de 8–15 páginas con evidencias reales, fuentes y declaración de IA firmada por el estudiante.
