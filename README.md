# Focus

Launcher ligero para Android (`com.focus.launcher`): inicio con reloj y clima, buscador de apps, apps fijadas/ocultas, bloqueo de apps con contraseña, tareas y una herramienta de widgets reales en el panel lateral.

## Estructura

- `apk/` — proyecto apktool: manifiesto, recursos y smali base.
- `src/` — fuentes Java de la herramienta de widgets.
- `stubs/` — stubs de compilación de clases ya presentes en la app.
- `tools/gen_r.py` — genera `R.java` desde `res/values/public.xml`.
- `build.sh` — compila, ensambla, alinea y firma el APK.

## Requisitos

- JDK 17+, Python 3.
- Android SDK con `platforms/android-36` y `build-tools` (`d8`, `aapt2`, `zipalign`, `apksigner`).
- `apktool` 3.x (`APKTOOL_JAR` opcional) y `baksmali`.

## Compilación

```bash
./build.sh release   # dist/Focus-2.3.apk
./build.sh debug     # dist/Focus-2.3-debug.apk
adb install -r dist/Focus-2.3.apk
```

Variables opcionales: `ANDROID_HOME`, `APKTOOL_JAR`, `AAPT2`, `PLATFORM_JAR`, `BUILD_TOOLS`, `D8`, `ZIPALIGN`, `APKSIGNER`, `BAKSMALI`, `KEYSTORE`, `KS_PASS`, `KEY_ALIAS`, `KEY_PASS`.

Si no existe `KEYSTORE` se genera uno de depuración. Para actualizar una instalación existente hay que firmar con la misma clave:

```bash
KEYSTORE=keystore/focus.keystore KS_PASS=... KEY_ALIAS=focus KEY_PASS=... ./build.sh release
```

## Notas

- Las fuentes de widgets se compilan con `javac` + `d8` y su smali se inyecta en `apk/` antes de ensamblar.
- `public.xml` conserva fijos los IDs que usa el smali base; los textos nuevos se resuelven por nombre.
- El orden, ancho, alto y bordes de los widgets se guardan en `focus_widgets.xml`.
