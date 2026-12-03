# ⚡ Pokémon API – Flutter

![Flutter](https://img.shields.io/badge/Flutter-SDK-02569B?logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-Language-0175C2?logo=dart&logoColor=white)
![REST API](https://img.shields.io/badge/API-REST-green)
![Material Design](https://img.shields.io/badge/Material-Design%203-757575)
![Version](https://img.shields.io/badge/version-1.1.0-blue)
![Status](https://img.shields.io/badge/status-educational-orange)

## 📖 Descripción

Aplicación móvil multiplataforma desarrollada con Flutter y Dart que
consume la API REST pública de Pokémon (PokéAPI).

La aplicación permite consultar un listado de Pokémon, recuperar sus
imágenes y presentar la información mediante una interfaz gráfica
basada en Material Design.

Este proyecto tiene un propósito académico y está orientado al
aprendizaje del desarrollo de aplicaciones móviles, consumo de
servicios REST y gestión del estado en Flutter.

## 🎯 Objetivos de aprendizaje

Al finalizar la revisión e implementación de este proyecto, el
estudiante estará en capacidad de:

- Comprender la estructura de un proyecto Flutter.
- Diferenciar StatelessWidget y StatefulWidget.
- Gestionar el estado mediante setState().
- Comprender el ciclo de vida de un StatefulWidget.
- Consumir servicios REST mediante peticiones HTTP.
- Procesar información en formato JSON.
- Implementar programación asíncrona con Future, async y await.
- Construir listas dinámicas mediante ListView.builder().
- Cargar imágenes desde Internet.
- Gestionar estados de carga y errores de conexión.
- Administrar y actualizar dependencias de Flutter.
- Generar aplicaciones para diferentes plataformas.

## ✨ Funcionalidades

- Consulta de los primeros 50 Pokémon.
- Recuperación de información desde PokéAPI.
- Visualización del nombre e imagen de cada Pokémon.
- Construcción dinámica de listas.
- Indicador de carga durante las peticiones HTTP.
- Manejo de errores de conexión.
- Botón para actualizar la información.
- Opción para reintentar una petición fallida.
- Manejo de errores durante la carga de imágenes.
- Interfaz basada en Material Design.

## 🛠️ Tecnologías utilizadas

| Tecnología | Propósito |
|---|---|
| Flutter | Framework de desarrollo multiplataforma |
| Dart | Lenguaje de programación |
| Material UI | Componentes de interfaz gráfica |
| HTTP | Consumo de servicios REST |
| JSON | Intercambio de información |
| PokéAPI | Fuente de información de Pokémon |
| Git | Control de versiones |
| GitHub | Repositorio de código fuente |
| Visual Studio Code | Entorno de desarrollo |

## 📋 Requisitos previos

Antes de ejecutar el proyecto, es necesario disponer de:

- Flutter SDK.
- Dart SDK, incluido con Flutter.
- Git.
- Visual Studio Code.
- Extensión Flutter para Visual Studio Code.
- Extensión Dart para Visual Studio Code.
- Conexión a Internet.
- Android SDK, Xcode o un navegador compatible,
  dependiendo de la plataforma de ejecución.

### Verificar la instalación

```bash
flutter --version
dart --version
flutter doctor -v
```

## 🚀 Instalación y ejecución

### 1. Clonar el repositorio

```bash
git clone https://github.com/jzaldumbide/pokemonapi_flutter.git
```

### 2. Ingresar al proyecto

```bash
cd pokemonapi_flutter
```

### 3. Abrir Visual Studio Code

```bash
code .
```

### 4. Instalar las dependencias

```bash
flutter pub get
```

### 5. Verificar el código

```bash
flutter analyze
```

### 6. Consultar los dispositivos disponibles

```bash
flutter devices
```

### 7. Ejecutar la aplicación

```bash
flutter run
```

También es posible ejecutar la aplicación desde Visual Studio Code
presionando F5 y seleccionando el dispositivo correspondiente.

## 💻 Ejecución por plataforma

| Plataforma | Comando |
|---|---|
| Android | `flutter run -d <device-id>` |
| iOS | `flutter run -d <device-id>` |
| Chrome | `flutter run -d chrome` |
| macOS | `flutter run -d macos` |
| Windows | `flutter run -d windows` |
| Linux | `flutter run -d linux` |

La disponibilidad de cada plataforma depende del sistema operativo,
la configuración del SDK y las herramientas instaladas.

## 📂 Estructura del proyecto

```text
pokemonapi_flutter/
│
├── android/               # Configuración de Android
├── ios/                   # Configuración de iOS
├── lib/
│   └── main.dart          # Código principal de la aplicación
├── linux/                 # Configuración de Linux
├── macos/                 # Configuración de macOS
├── web/                   # Configuración Web
├── windows/               # Configuración de Windows
├── test/                  # Pruebas automatizadas
├── pubspec.yaml           # Configuración y dependencias
├── pubspec.lock           # Versiones resueltas
├── analysis_options.yaml # Reglas de análisis estático
└── README.md              # Documentación
```

## 🏗️ Arquitectura de la aplicación

La aplicación utiliza una arquitectura sencilla, adecuada para
comprender los fundamentos de Flutter y el consumo de servicios REST.

```mermaid
flowchart TD
    A[Usuario] --> B[Interfaz Flutter]
    B --> C[PokemonList - StatefulWidget]
    C --> D[fetchPokemon]
    D --> E[Cliente HTTP]
    E --> F[PokéAPI REST]
    F --> G[Respuesta JSON]
    G --> H[Procesamiento de datos]
    H --> I[setState]
    I --> J[ListView.builder]
    J --> A
```

En esta primera implementación, la interfaz gráfica, el consumo de
la API y la gestión del estado se encuentran en el archivo main.dart.

Esta decisión permite concentrarse inicialmente en los conceptos
fundamentales antes de implementar una arquitectura por capas.

## 🌐 Consumo de PokéAPI

PokéAPI es una API REST pública que proporciona información
relacionada con el universo Pokémon.

No requiere una clave de acceso para las consultas utilizadas
en este proyecto.

### Endpoint principal

```http
GET https://pokeapi.co/api/v2/pokemon?limit=50
```

### Ejemplo simplificado de respuesta

```json
{
  "results": [
    {
      "name": "bulbasaur",
      "url": "https://pokeapi.co/api/v2/pokemon/1/"
    },
    {
      "name": "ivysaur",
      "url": "https://pokeapi.co/api/v2/pokemon/2/"
    }
  ]
}
```

### Endpoint de detalle

```http
GET https://pokeapi.co/api/v2/pokemon/1/
```

El endpoint de detalle permite recuperar información adicional,
incluyendo imágenes, habilidades, tipos y estadísticas.

### Recuperación de la imagen

```dart
detailsData['sprites']['front_default']
```

La aplicación utiliza esta propiedad para mostrar la imagen
correspondiente a cada Pokémon.

## 🔄 Flujo de funcionamiento

```mermaid
sequenceDiagram
    participant U as Usuario
    participant F as Flutter
    participant A as PokéAPI

    U->>F: Iniciar aplicación
    F->>F: initState()
    F->>F: fetchPokemon()
    F->>F: Activar indicador de carga
    F->>A: GET /pokemon?limit=50
    A-->>F: Lista de Pokémon en JSON

    loop Por cada Pokémon
        F->>A: GET información detallada
        A-->>F: Datos e imagen
    end

    F->>F: Actualizar estado con setState()
    F-->>U: Mostrar listado de Pokémon
```

La implementación realiza una petición inicial y hasta 50 peticiones
adicionales para recuperar los detalles de cada Pokémon.

Este enfoque facilita el aprendizaje de la programación asíncrona,
aunque puede optimizarse en futuras versiones.

## 🧠 Conceptos fundamentales de Flutter

### StatelessWidget

Representa un widget que no administra un estado mutable propio.

```dart
class PokemonApp extends StatelessWidget {
  const PokemonApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Pokémon API',
      home: const PokemonList(),
    );
  }
}
```

### StatefulWidget

Permite construir componentes cuya interfaz puede cambiar durante
la ejecución de la aplicación.

```dart
class PokemonList extends StatefulWidget {
  const PokemonList({super.key});

  @override
  State<PokemonList> createState() => _PokemonListState();
}
```

### Gestión del estado

El método setState() notifica a Flutter que el estado del widget
ha cambiado y que debe reconstruir su interfaz.

```dart
setState(() {
  _pokemonList = pokemonWithImages;
});
```

### Ciclo de vida

El método initState() se ejecuta cuando se inicializa el objeto
State asociado al widget.

```dart
@override
void initState() {
  super.initState();
  fetchPokemon();
}
```

### Programación asíncrona

Las peticiones HTTP se realizan mediante Future, async y await.

```dart
Future<void> fetchPokemon() async {
  final response = await http.get(url);
}
```

El uso de await permite esperar el resultado de una operación
asíncrona sin bloquear el hilo principal mientras se completa
la petición.

### Construcción dinámica de listas

```dart
ListView.builder(
  itemCount: _pokemonList.length,
  itemBuilder: (context, index) {
    final pokemon = _pokemonList[index];

    return ListTile(
      title: Text(pokemon['name']),
    );
  },
)
```

## 📦 Gestión de dependencias

Las dependencias del proyecto se encuentran definidas en el
archivo pubspec.yaml.

| Dependencia | Función |
|---|---|
| flutter | SDK principal |
| material_ui | Componentes Material Design |
| http | Peticiones HTTP |
| cupertino_icons | Iconografía de Cupertino |
| flutter_test | Pruebas automatizadas |
| flutter_lints | Reglas de calidad de código |

### Actualizar dependencias

Consultar las versiones disponibles:

```bash
flutter pub outdated
```

Simular una actualización de versiones mayores:

```bash
flutter pub upgrade --major-versions --dry-run
```

Actualizar las dependencias:

```bash
flutter pub upgrade --major-versions
```

### Actualizar Flutter

```bash
flutter channel stable
flutter upgrade
flutter doctor -v
```

### Migración de Material UI

Dependiendo de la versión de Flutter instalada, el SDK puede
requerir la biblioteca tradicional:

```dart
import 'package:flutter/material.dart';
```

O el paquete independiente:

```dart
import 'package:material_ui/material_ui.dart';
```

Para instalar el paquete independiente, cuando sea compatible
con el SDK utilizado:

```bash
flutter pub add material_ui
```

Es importante verificar la compatibilidad del SDK y las
dependencias antes de modificar las importaciones.

### Migración automática de código

```bash
dart fix --dry-run
dart fix --apply
dart format lib
flutter analyze
```

## 📱 Generación del APK

Para generar una versión de distribución para Android:

```bash
flutter build apk --release
```

El archivo generado normalmente se encuentra en:

```text
build/app/outputs/flutter-apk/app-release.apk
```

Para generar un Android App Bundle:

```bash
flutter build appbundle --release
```

## 🌍 Generación de la aplicación Web

```bash
flutter build web --release
```

Los archivos generados se encuentran en:

```text
build/web/
```

Estos archivos pueden desplegarse en un servicio de alojamiento
Web compatible.

## 🧪 Pruebas y calidad de código

Ejecutar el análisis estático:

```bash
flutter analyze
```

Ejecutar las pruebas automatizadas:

```bash
flutter test
```

Formatear el código:

```bash
dart format .
```

Las pruebas existentes deben mantenerse alineadas con los
widgets y funcionalidades de la aplicación.

## 🔧 Solución de problemas

### Error al resolver dependencias

```bash
flutter clean
flutter pub get
```

### Dependencias desactualizadas

```bash
flutter pub outdated
flutter pub upgrade --major-versions
```

### Error en las importaciones de Dart

Verificar la versión del SDK y las dependencias instaladas:

```bash
flutter --version
flutter pub deps
flutter analyze
```

Desde Visual Studio Code también se puede ejecutar:

```text
Dart: Restart Analysis Server
```

### No se detectan dispositivos

```bash
flutter doctor -v
flutter devices
```

### Problemas de conexión con PokéAPI

- Verificar la conexión a Internet.
- Comprobar la disponibilidad del endpoint.
- Revisar el código de estado HTTP.
- Verificar los permisos de Internet en Android.
- Revisar los mensajes de error en la consola.

## 🎓 Actividades propuestas para estudiantes

### Nivel 1 – Fundamentos

- [ ] Cambiar los colores de la aplicación.
- [ ] Mostrar los nombres con la primera letra en mayúscula.
- [ ] Modificar la cantidad de Pokémon consultados.
- [ ] Incorporar un contador de Pokémon.
- [ ] Personalizar el indicador de carga.

### Nivel 2 – Interfaces gráficas

- [ ] Reemplazar ListView por GridView.
- [ ] Crear tarjetas personalizadas mediante Card.
- [ ] Incorporar un campo de búsqueda.
- [ ] Agregar un tema oscuro.
- [ ] Implementar un diseño adaptable a diferentes pantallas.

### Nivel 3 – Consumo de servicios REST

- [ ] Mostrar el peso y la altura.
- [ ] Mostrar los tipos de Pokémon.
- [ ] Consultar las habilidades.
- [ ] Presentar las estadísticas de combate.
- [ ] Implementar paginación.
- [ ] Crear una pantalla de detalle.

### Nivel 4 – Arquitectura de software

- [ ] Crear una clase Pokemon.
- [ ] Implementar serialización y deserialización JSON.
- [ ] Separar la lógica de consumo de la API.
- [ ] Crear una clase PokemonService.
- [ ] Organizar el código en modelos, servicios y pantallas.
- [ ] Implementar un mecanismo de gestión de estado.

### Nivel 5 – Optimización y funcionalidades avanzadas

- [ ] Optimizar las peticiones HTTP mediante Future.wait().
- [ ] Implementar almacenamiento local.
- [ ] Crear una lista de Pokémon favoritos.
- [ ] Incorporar caché de imágenes.
- [ ] Implementar funcionamiento sin conexión.
- [ ] Incorporar autenticación con Firebase o Supabase.
- [ ] Implementar pruebas unitarias y de widgets.

## 🏛️ Arquitectura propuesta para futuras versiones

```text
lib/
├── main.dart
├── models/
│   └── pokemon.dart
├── services/
│   └── pokemon_service.dart
├── screens/
│   ├── pokemon_list_screen.dart
│   └── pokemon_detail_screen.dart
├── widgets/
│   ├── pokemon_card.dart
│   ├── loading_widget.dart
│   └── error_widget.dart
├── providers/
│   └── pokemon_provider.dart
└── utils/
    └── constants.dart
```

```mermaid
flowchart LR
    A[Presentation] --> B[State Management]
    B --> C[Services]
    C --> D[PokéAPI]
    C --> E[Models]
    B --> F[Local Storage]
```

Esta arquitectura constituye una propuesta de evolución del
proyecto y no corresponde necesariamente a la implementación
actual.

## 📚 Recursos de aprendizaje

- [Flutter Documentation](https://docs.flutter.dev/)
- [Dart Documentation](https://dart.dev/)
- [Flutter Cookbook](https://docs.flutter.dev/cookbook)
- [Flutter Networking](https://docs.flutter.dev/cookbook/networking/fetch-data)
- [PokéAPI Documentation](https://pokeapi.co/docs/v2)
- [HTTP Package](https://pub.dev/packages/http)
- [Material Design](https://m3.material.io/)
- [Visual Studio Code](https://code.visualstudio.com/)

## 📝 Historial de versiones

### Versión 1.1.0 – Actualización propuesta

- Actualización de dependencias.
- Migración de Material UI según compatibilidad del SDK.
- Mejoras en la gestión del estado.
- Manejo de errores de conexión.
- Botón de actualización.
- Mejoras en la documentación.
- Incorporación de actividades académicas.

### Versión 1.0.0

- Implementación inicial.
- Consumo de PokéAPI.
- Visualización de nombres e imágenes.
- Gestión básica del estado.

## 👨‍💻 Autor

**Juan Pablo Zaldumbide**

Proyecto académico para la enseñanza de Desarrollo de
Aplicaciones Móviles.

- GitHub: [@jzaldumbide](https://github.com/jzaldumbide)

## 🙏 Agradecimientos

- Comunidad de Flutter.
- Comunidad de Dart.
- Desarrolladores y colaboradores de PokéAPI.

Pokémon y sus personajes pertenecen a sus respectivos
titulares de derechos.

Este proyecto tiene fines educativos y no está afiliado
oficialmente con The Pokémon Company.

---

⭐ Si este proyecto te ha resultado útil, puedes apoyar el
repositorio con una estrella en GitHub.

**Learn by building. Build by experimenting.**
# flutterInfiteScrollogin
