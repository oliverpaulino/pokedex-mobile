
import 'package:flutter/material.dart';

import '../../domain/pokemon_detail.dart';

class PokemonMovesWidget extends StatefulWidget {
  final List<PokemonMove> moves;

  const PokemonMovesWidget({
    super.key,
    required this.moves,
  });

  @override
  State<PokemonMovesWidget> createState() =>
      _PokemonMovesWidgetState();
}

class _PokemonMovesWidgetState
    extends State<PokemonMovesWidget> {

  String? _versionSeleccionada;

  // Metodo seleccionado por defecto.
  String _metodoSeleccionado = 'level-up';

  String _ordenSeleccionado = 'nivel';

  // Traducciones de los grupos de versiones.
  String _nombreVersion(String version) {
    return switch (version) {
      'scarlet-violet' => 'Scarlet / Violet',
      'sword-shield' => 'Sword / Shield',
      'legends-arceus' => 'Legends Arceus',
      'lets-go-pikachu-lets-go-eevee' =>
      "Let's Go Pikachu / Eevee",
      _ => version.replaceAll('-', ' '),
    };
  }

  @override
  Widget build(BuildContext context) {

    // Obtener las versiones disponibles sin duplicados.
    final versiones = widget.moves
        .map((movimiento) => movimiento.versionGroup)
        .toSet()
        .toList()
      ..sort();

    if (versiones.isEmpty) {
      return const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Movimientos',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 12),
          Text('No hay movimientos disponibles localmente'),
        ],
      );
    }

    // Elegir una version que realmente este disponible.
    final versionActual =
    versiones.contains(_versionSeleccionada)
        ? _versionSeleccionada!
        : versiones.contains('scarlet-violet')
        ? 'scarlet-violet'
        : versiones.first;

    // Filtrar por version y metodo de aprendizaje.
    final movimientosFiltrados = widget.moves
        .where((movimiento) {
      return movimiento.versionGroup == versionActual &&
          movimiento.learnMethod == _metodoSeleccionado;
    })
        .toList();

    // Ordenar los movimientos.
    movimientosFiltrados.sort((a, b) {
      if (_ordenSeleccionado == 'nombre') {
        return a.name.compareTo(b.name);
      }

      final resultado =
      a.levelLearned.compareTo(b.levelLearned);

      if (resultado == 0) {
        return a.name.compareTo(b.name);
      }

      return resultado;
    });

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Movimientos',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),

        const SizedBox(height: 16),

        // Selector del grupo de versiones.
        const Text('Grupo de versiones'),

        DropdownButton<String>(
          isExpanded: true,
          value: versionActual,
          items: versiones.map((version) {
            return DropdownMenuItem(
              value: version,
              child: Text(
                _nombreVersion(version),
                overflow: TextOverflow.ellipsis,
              ),
            );
          }).toList(),
          onChanged: (valor) {
            if (valor != null) {
              setState(() {
                _versionSeleccionada = valor;
              });
            }
          },
        ),

        const SizedBox(height: 12),

        // Selector del metodo de aprendizaje.
        const Text('Método de aprendizaje'),

        DropdownButton<String>(
          isExpanded: true,
          value: _metodoSeleccionado,
          items: const [
            DropdownMenuItem(
              value: 'level-up',
              child: Text('Level-up'),
            ),
            DropdownMenuItem(
              value: 'machine',
              child: Text('TM'),
            ),
            DropdownMenuItem(
              value: 'tutor',
              child: Text('Tutor'),
            ),
            DropdownMenuItem(
              value: 'egg',
              child: Text('Egg'),
            ),
          ],
          onChanged: (valor) {
            if (valor != null) {
              setState(() {
                _metodoSeleccionado = valor;
              });
            }
          },
        ),

        const SizedBox(height: 12),

        // Selector del criterio de ordenacion.
        const Text('Ordenar por'),

        DropdownButton<String>(
          isExpanded: true,
          value: _ordenSeleccionado,
          items: const [
            DropdownMenuItem(
              value: 'nivel',
              child: Text('Nivel'),
            ),
            DropdownMenuItem(
              value: 'nombre',
              child: Text('Nombre'),
            ),
          ],
          onChanged: (valor) {
            if (valor != null) {
              setState(() {
                _ordenSeleccionado = valor;
              });
            }
          },
        ),

        const SizedBox(height: 12),

        Text(
          '${movimientosFiltrados.length} movimientos',
        ),

        const Divider(),

        if (movimientosFiltrados.isEmpty)
          const Text(
            'No hay movimientos para esta versión y método',
          )
        else
          SizedBox(
            height: 320,
            child: ListView.builder(
              primary: false,
              itemCount: movimientosFiltrados.length,
              itemBuilder: (context, index) {
                final movimiento =
                movimientosFiltrados[index];

                return Card(
                  child: ListTile(
                    leading: const Icon(
                      Icons.bolt,
                    ),
                    title: Text(
                      movimiento.name.replaceAll('-', ' '),
                    ),
                    subtitle: Text(
                      movimiento.learnMethod == 'level-up'
                          ? 'Nivel ${movimiento.levelLearned}'
                          : 'Método: ${movimiento.learnMethod}',
                    ),
                  ),
                );
              },
            ),
          ),
      ],
    );
  }
}
