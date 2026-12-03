# SM2_ExamenUnidad3 – Pondera (Soluciones Móviles II)

[![Quality Check](https://github.com/NicolasT1/SM2_ExamenUnidad3/actions/workflows/quality-check.yml/badge.svg)](https://github.com/NicolasT1/SM2_ExamenUnidad3/actions/workflows/quality-check.yml)

- **Curso:** SI-988 Soluciones Móviles II
- **Autor:** Nicolas Alonso Telleria Espinoza
- **Docente:** Dr. Oscar Juan Jimenez Flores
- **Tipo de examen:** 1 – Pipeline de calidad en cada cambio

App Flutter **Pondera**: calcula promedios ponderados de cursos, ciclos y unidades, con login (Firebase Auth) y datos en Firestore.

## Workflows creados

| Archivo | Disparadores | Qué hace |
|---|---|---|
| `.github/workflows/quality-check.yml` | `push` y `pull_request` hacia `main` | Checkout, instala Flutter (versión fija, con caché), `flutter pub get`, verifica formato, `flutter analyze --fatal-infos --fatal-warnings`, ejecuta `flutter test` y publica el reporte como artefacto `test-report`. Con `concurrency` y `timeout-minutes: 15`. |

## Lista de cambios

1. Se creó el workflow `quality-check.yml` (Ítem 1).
2. Se añadieron los pasos de formato y análisis estático con advertencias como error, y se corrigieron las advertencias del código (Ítem 2).
3. Se creó `test/main_test.dart` con pruebas de `Validators` y `CalculadoraPromedio`, y se publica el reporte de pruebas (Ítem 3).
4. Regla de protección en `main` que exige PR y el check **Quality Check**; demostración con la rama `fix/prueba-rota` (Ítem 4).
5. Caché de Flutter/pub, `concurrency`, `timeout-minutes` y esta insignia de estado (Ítem 5).

## Archivos del proyecto afectados

- `.github/workflows/quality-check.yml` (nuevo)
- `test/main_test.dart` (nuevo)
- `README.md` (modificado)
- `.gitignore` (excluye `build/`, `.dart_tool/`, `.gradle/`)
- Archivos de `lib/` y `test/` corregidos por formato/análisis (completar con la tabla del Ítem 2)
- `lib/services/calculadora_promedio.dart` (modificado temporalmente en `fix/prueba-rota` y restaurado)

Verificaci�n en vivo con el docente.
