import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:pokemonapi/main.dart';

void main() {
  testWidgets('PokemonApp muestra el título y maneja errores de red',
      (WidgetTester tester) async {
    await tester.pumpWidget(const PokemonApp());

    // El título de la AppBar y el botón de recargar deben estar presentes.
    expect(find.text('Lista de Pokémon'), findsOneWidget);
    expect(find.byIcon(Icons.refresh), findsOneWidget);

    // En los tests las peticiones HTTP reales fallan, así que la app
    // debe terminar mostrando el mensaje de error y el botón de reintentar.
    await tester.pumpAndSettle();
    expect(find.text('Reintentar'), findsOneWidget);
  });
}
