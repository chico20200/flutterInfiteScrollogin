# Pokémon API – Flutter con Infinite Scrolling

Aplicación Flutter que consume la [PokeAPI](https://pokeapi.co/) y muestra una lista de Pokémon con su imagen. La lista se carga **por páginas**: cuando el usuario llega al final, se piden automáticamente los siguientes Pokémon (infinite scrolling).

## ¿Cómo funciona?

La PokeAPI permite paginar con dos parámetros:

- `offset`: desde qué Pokémon empezar.
- `limit`: cuántos Pokémon traer.

Ejemplo: `https://pokeapi.co/api/v2/pokemon?offset=20&limit=20` devuelve del Pokémon 21 al 40. La respuesta incluye el campo `next`, que es `null` cuando ya no quedan más páginas.

La app usa un `ScrollController` que detecta cuándo el usuario está cerca del final de la lista. En ese momento pide la siguiente página y la **añade** a la lista existente.

## Pasos de implementación

Todos los cambios se hicieron en `lib/main.dart`, dentro de la clase `_PokemonListState`.

### 1. Agregar variables de estado

```dart
bool _hasMore = true;                                   // ¿Quedan más páginas?
final ScrollController _scrollController = ScrollController();
int _offset = 0;                                        // Desde dónde pedir
final int _limit = 20;                                  // Tamaño de cada página
```

Se usa una página de 20 porque por cada Pokémon se hace una petición extra para obtener la imagen.

### 2. Usar paginación en la URL

Se reemplazó `?limit=50` por:

```dart
final url = Uri.parse(
  'https://pokeapi.co/api/v2/pokemon?offset=$_offset&limit=$_limit',
);
```

### 3. Añadir resultados en lugar de reemplazarlos

```dart
setState(() {
  _pokemonList.addAll(pokemonWithImages);
  _offset += _limit;
  _hasMore = data['next'] != null;
});
```

### 4. Evitar peticiones duplicadas

Al inicio de `fetchPokemon()`:

```dart
if (_isLoading || !_hasMore) return;
```

Sin esta guarda, el listener del scroll se dispara muchas veces seguidas y pediría la misma página repetida.

### 5. Escuchar el scroll

En `initState()`, antes de la primera llamada a `fetchPokemon()`:

```dart
_scrollController.addListener(() {
  if (_scrollController.position.pixels >=
      _scrollController.position.maxScrollExtent - 200) {
    fetchPokemon();
  }
});
```

El margen de `200` píxeles hace que la siguiente página empiece a cargarse un poco antes de llegar al fondo.

### 6. Liberar el controller

```dart
@override
void dispose() {
  _scrollController.dispose();
  super.dispose();
}
```

### 7. Mostrar el spinner y el error de pantalla completa solo en la primera carga

En `buildBody()`:

```dart
if (_isLoading && _pokemonList.isEmpty) { /* spinner central */ }

if (_errorMessage != null && _pokemonList.isEmpty) { /* pantalla de error */ }
```

Si no se hace esto, la lista desaparece mientras carga la página siguiente y se pierde la posición del scroll.

### 8. Conectar el ListView y mostrar un indicador al final

```dart
return ListView.builder(
  controller: _scrollController,
  itemCount: _pokemonList.length + (_hasMore ? 1 : 0),
  itemBuilder: (context, index) {
    if (index == _pokemonList.length) {
      return const Padding(
        padding: EdgeInsets.all(16),
        child: Center(child: CircularProgressIndicator()),
      );
    }
    final pokemon = _pokemonList[index];
    // ... ListTile del Pokémon
  },
);
```

El elemento extra al final de la lista es el spinner que se ve mientras llega la siguiente página.

### 9. Reiniciar la lista al refrescar

Como ahora `fetchPokemon()` **añade** elementos, el botón de refrescar necesita volver a empezar desde cero:

```dart
void _refresh() {
  setState(() {
    _pokemonList.clear();
    _offset = 0;
    _hasMore = true;
  });
  fetchPokemon();
}
```

Este método se usa en el `IconButton` del `AppBar` y en el botón **Reintentar**.

## Ejecutar el proyecto

```bash
flutter pub get
flutter run
```

> Después de agregar campos nuevos o cambiar `initState()`, reinicia la app por completo (Hot Restart o volver a ejecutar). Hot Reload no vuelve a ejecutar `initState()`.

## Cómo probarlo

1. Abre la app: se cargan los primeros 20 Pokémon.
2. Haz scroll hasta el final: aparece un spinner y luego se añaden los Pokémon del 21 al 40.
3. Sigue bajando: la lista crece hasta que la API ya no devuelve más páginas.
4. Pulsa el botón de refrescar: la lista vuelve a empezar desde el Pokémon #1.

## Evidencia del infinite scrolling

La captura muestra la app después de llegar al final de la primera página (Pokémon #1 al #20):

- Los últimos elementos de la primera página (#13 al #20) siguen visibles, porque la lista **no se reemplaza** mientras carga la siguiente página.
- Al final aparece el `CircularProgressIndicator`, que es el elemento extra del `ListView` (paso 8) e indica que se está pidiendo la página siguiente (`offset=20&limit=20`).
- El botón de refrescar del `AppBar` está desactivado porque `_isLoading` es `true` mientras dura la petición.

<img width="657" height="682" alt="image" src="https://github.com/user-attachments/assets/b0e03d52-cd8d-400b-8b1a-4f3d5971ade2" />
