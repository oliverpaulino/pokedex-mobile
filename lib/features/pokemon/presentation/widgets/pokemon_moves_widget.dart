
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

class _PokemonMovesWidgetState extends State<PokemonMovesWidget> {
  String? _version;
  String _metodo = 'level-up';
  String _orden = 'nivel';

  @override
  Widget build(BuildContext context) {
    // Obtener las versiones disponibles sin repetir.
    final versiones = widget.moves
        .map((m) => m.versionGroup)
        .toSet()
        .toList();

    if (versiones.isEmpty) {
      return const Text('Movimientos no disponibles');
    }

    // Seleccionar una version disponible.
    final versionActual = versiones.contains(_version)
        ? _version!
        : versiones.first;

    // Filtrar por version y metodo.
    final movimientos = widget.moves.where((m) {
      return m.versionGroup == versionActual &&
          m.learnMethod == _metodo;
    }).toList();

    // Ordenar por nivel o nombre.
    movimientos.sort((a, b) {
      if (_orden == 'nivel') {
        return a.levelLearned.compareTo(b.levelLearned);
      }

      return a.name.compareTo(b.name);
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

        // Filtro por version.
        DropdownButton<String>(
          isExpanded: true,
          value: versionActual,
          items: versiones.map((v) {
            return DropdownMenuItem(
              value: v,
              child: Text(v),
            );
          }).toList(),
          onChanged: (valor) {
            setState(() {
              _version = valor;
            });
          },
        ),

        // Filtro por metodo.
        DropdownButton<String>(
          value: _metodo,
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
            setState(() {
              _metodo = valor!;
            });
          },
        ),

        // Ordenacion.
        DropdownButton<String>(
          value: _orden,
          items: const [
            DropdownMenuItem(
              value: 'nivel',
              child: Text('Ordenar por nivel'),
            ),
            DropdownMenuItem(
              value: 'nombre',
              child: Text('Ordenar por nombre'),
            ),
          ],
          onChanged: (valor) {
            setState(() {
              _orden = valor!;
            });
          },
        ),

        Text('${movimientos.length} movimientos'),

        const Divider(),

        // Encabezado de la tabla.
        const Row(
          children: [
            Expanded(child: Text('Movimiento')),
            Text('Nivel'),
          ],
        ),

        const Divider(),

        if (movimientos.isEmpty)
          const Text('No hay movimientos para este filtro')
        else
          SizedBox(
            height: 300,
            child: ListView.builder(
              primary: false,
              itemCount: movimientos.length,
              itemBuilder: (context, index) {
                final m = movimientos[index];

                return ListTile(
                  title: Text(m.name),
                  trailing: Text(
                    _metodo == 'level-up'
                        ? '${m.levelLearned}'
                        : '-',
                  ),
                );
              },
            ),
          ),
      ],
    );
  }
}
