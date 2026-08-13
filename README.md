# F1 Encyclopedia 🏎️

App Flutter (Android/iOS) tipo enciclopedia de Fórmula 1: pilotos, escuderías,
circuitos, temporadas históricas, temporada actual y un glosario del
reglamento FIA explicado en lenguaje sencillo.

## Fuentes de datos (100% gratis, sin API key)

- **Jolpica-F1** (`https://api.jolpi.ca/ergast/f1`): sucesor oficial de la
  extinta API Ergast. Datos históricos desde 1950: pilotos, constructores,
  circuitos, calendario, resultados y clasificaciones.
- **OpenF1** (`https://api.openf1.org/v1`): datos de sesiones recientes,
  útil si más adelante quieres agregar telemetría o posiciones en vivo.

Ninguna de las dos requiere registro ni token — por eso no hay archivo de
configuración de API keys.

## Cómo compilarlo tú mismo (gratis)

### 1. Instala las herramientas (una sola vez)
1. Instala **Flutter SDK**: https://docs.flutter.dev/get-started/install
2. Instala **Android Studio** (incluye el emulador de Android) o conecta tu
   celular Android por USB con "depuración USB" activada.
3. Corre `flutter doctor` en una terminal para verificar que todo esté listo.

### 2. Prepara el proyecto
```bash
cd f1_encyclopedia
flutter pub get
```

### 3. Ejecuta la app
Con un emulador abierto o tu celular conectado:
```bash
flutter run
```

### 4. Genera el instalable (APK) para tu celular
```bash
flutter build apk --release
```
El archivo queda en `build/app/outputs/flutter-apk/app-release.apk`,
listo para instalarse directamente en un Android (sin pasar por Play Store).

## Estructura del proyecto

```
lib/
 ├── main.dart                  # Punto de entrada
 ├── theme/app_theme.dart       # Colores, tipografía, estilo "racing"
 ├── models/                    # Driver, Circuit, Race, Constructor, Regulation
 ├── services/f1_api_service.dart  # Toda la conexión a las APIs
 ├── widgets/state_widgets.dart # Loading / error reutilizables
 └── screens/
      ├── home_screen.dart          # Navegación inferior
      ├── current_season_screen.dart # Pilotos/Escuderías/Calendario actuales
      ├── drivers_screen.dart + driver_detail_screen.dart
      ├── circuits_screen.dart + circuit_detail_screen.dart
      ├── seasons_screen.dart        # Histórico 1950-presente
      └── regulations_screen.dart    # Glosario FIA con buscador
```

## Compilar en la nube con Codemagic (sin instalar nada)

Este proyecto ya incluye un archivo `codemagic.yaml` listo para usar:

1. Sube esta carpeta completa a un repositorio de GitHub.
2. En Codemagic, cuando conectes el repo, elige **"Switch to YAML configuration"**
   en vez del editor visual — Codemagic detectará automáticamente el archivo
   `codemagic.yaml` incluido aquí y ya trae los 3 pasos necesarios:
   completar los archivos nativos que faltan, obtener dependencias, y
   compilar el APK.
3. Dale a **Start new build**. El `.apk` queda listo en la sección
   "Artifacts" al terminar.

## Ideas para seguir ampliándola (tú solo, o pidiéndome ayuda por partes)

1. **Detalle de piloto con resultados históricos**: ya dejé el comentario
   exacto en `driver_detail_screen.dart` con el endpoint a usar.
2. **Mapa real de circuitos**: agrega el paquete `flutter_map` (gratis,
   basado en OpenStreetMap, sin API key) y usa `circuit.lat` / `circuit.lng`.
3. **Comparador de pilotos**: pantalla que muestre dos pilotos lado a lado.
4. **Modo favoritos**: guarda pilotos/escuderías favoritas con
   `shared_preferences` (gratis, almacenamiento local).
5. **Reglamento ampliado**: agrega más `RegulationTopic` en
   `regulation_topic.dart` — es solo una lista, no necesitas tocar la UI.

## Nota sobre el reglamento

El apartado de "Reglamento FIA" de esta app es un **glosario propio en
lenguaje sencillo**, no el documento oficial (que cambia cada temporada y
se publica en fia.com). Es información de referencia rápida que puedes
seguir ampliando tú mismo editando la lista en `regulation_topic.dart`.
