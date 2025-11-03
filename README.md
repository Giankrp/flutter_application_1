# Personas App (Flutter)

Una aplicación Flutter sencilla y práctica para listar personas relevantes de la historia de la computación, mostrar sus imágenes y abrir su biografía en Wikipedia.

## ✨ Características

- Lista de personas con imagen, nombre y acceso rápido a su biografía.
- Carga de imágenes desde internet con indicador de progreso y manejo de errores.
- Botón flotante para agregar nuevas personas (nombre, URL de imagen, URL de Wikipedia).
- Apertura de enlaces externos con `url_launcher` (modo aplicación externa).
- Diseño limpio usando Material Design.

## 🧱 Tecnologías y Paquetes

- Flutter + Material Design
- Paquete: `url_launcher` (abrir URLs en navegador/aplicaciones)
- Plataformas soportadas: Android, iOS, Web, Windows, macOS, Linux

## 🗂️ Estructura del Proyecto

- `lib/main.dart`: Lógica principal, widgets y pantallas.
- `android/`, `ios/`, `web/`, `windows/`, `macos/`, `linux/`: configuración específica por plataforma.
- `pubspec.yaml`: dependencias y configuración del proyecto.

## 📸 Capturas (sugeridas)

- Pantalla principal mostrando tarjetas de personas.
- Estado de carga de imagen y estado de error.
- Pantalla de “Agregar Persona”.

_(Puedes añadir imágenes en el futuro dentro de `docs/` o en el README.)_

## 🚀 Instalación y Ejecución

- Asegúrate de tener Flutter instalado y configurado.
- Instala dependencias:

```bash
flutter pub get
```

- Ejecuta la app:

```bash
flutter run
```

- Si tienes problemas, limpia el proyecto y vuelve a compilar:

```bash
flutter clean
```

## 📱 Permisos por Plataforma

- Android:
  - Es necesario el permiso de internet para cargar imágenes y abrir enlaces.
  - Verifica que en `android/app/src/main/AndroidManifest.xml` exista:

    ```xml
    <uses-permission android:name="android.permission.INTERNET" />
    ```

- iOS:
  - No requiere permisos adicionales para `url_launcher` básico y `Image.network`.
- Web:
  - Funciona sin permisos; considera restricciones CORS según el servidor de imágenes.

## 🧭 Uso

1. Abre la app y navega por la lista de personas.
2. Toca “Ver biografia” para abrir su página en Wikipedia.
3. Usa el botón flotante “+” para agregar una nueva persona:
   - Nombre
   - URL de imagen (http/https)
   - URL de Wikipedia (http/https)

## 🧩 Arquitectura y Componentes

- `Persona`: modelo simple con `nombre`, `imgUrl`, `wikiUrl`.
- `MainApp`: configuración del `MaterialApp` y tema.
- `PersonasScreen`: lista de personas en tarjetas, con imagen y botón de biografía.
- `AddPersonaScreen`: formulario para agregar nuevas personas.
- `_launchUrl(String url)`: helper para abrir URLs usando `url_launcher`.

## 🖼️ Manejo de Imágenes

- `Image.network` con:
  - `loadingBuilder`: muestra `CircularProgressIndicator` mientras descarga.
  - `errorBuilder`: muestra un ícono si falla la carga.

Esto mejora la UX y evita que la app se bloquee cuando hay problemas de red.

## 🌐 Apertura de Enlaces (url_launcher)

- Se usa `LaunchMode.externalApplication` para abrir enlaces en el navegador o app externa.
- Si ves el error “No se pudo abrir la URL”:
  - Verifica que la URL sea válida (`http/https`).
  - Asegúrate de tener internet en el dispositivo/emulador.
  - En Android, confirma el permiso `INTERNET`.

## ✅ Buenas Prácticas Implementadas

- Widgets separados por responsabilidad (`MainApp`, `PersonasScreen`, `AddPersonaScreen`).
- Manejo de estados visuales en imágenes (cargando/error).
- Helper dedicado para abrir enlaces.
- Uso de `const` cuando aplica para optimización.

## ⚠️ Problemas Conocidos y Mejoras Sugeridas

- Lista `_personas` es global y mutable:
  - Mejora sugerida: usar `StatefulWidget` con `setState`, `Provider`, `Riverpod` o `Bloc`.
- Formulario sin validación:
  - Mejora sugerida: validar URLs con `Uri.tryParse` y campos vacíos con `TextFormField` + `Form`.
- Feedback de errores en `_launchUrl`:
  - Mejora sugerida: envolver en `try-catch` y mostrar `SnackBar` en lugar de `throw`.

## 🛠️ Comandos Útiles

- Ver versión de Flutter:

```bash
flutter --version
```

- Actualizar dependencias (si cambias `pubspec.yaml`):

```bash
flutter pub get
```

- Ejecutar en dispositivo específico (ejemplo Android):

```bash
flutter run -d android
```

- Compilar APK de prueba (Android):

```bash
flutter build apk
```

---

Hecho con cariño para aprender Flutter y construir interfaces limpias y funcionales. ¿Quieres que también te deje un ejemplo de validación de formularios y mejoras de estado en este proyecto?
