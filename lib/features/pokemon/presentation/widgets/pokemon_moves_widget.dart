import 'package:flutter/material.dart';
import 'package:pokedex/core/localization/idioma.dart';

import '../../domain/pokemon_detail.dart';

class PokemonMovesWidget extends StatefulWidget {
  final List<PokemonMove> moves;

  const PokemonMovesWidget({
    super.key,
    required this.moves,
  });

  @override
  State<PokemonMovesWidget> createState() => _PokemonMovesWidgetState();
}

class _PokemonMovesWidgetState extends State<PokemonMovesWidget> {
  String? _version;
  String _metodo = 'level-up';
  String _orden = 'nivel';

  @override
  Widget build(BuildContext context) {
    // Obtener las versiones disponibles sin repetir.
    final versiones = widget.moves.map((m) => m.versionGroup).toSet().toList();

    if (versiones.isEmpty) {
      return Text(
        context.tr(
          'Movimientos no disponibles',
          'Moves not available',
        ),
      );
    }

    // Seleccionar una versión disponible.
    final versionActual =
    versiones.contains(_version) ? _version! : versiones.first;

    // Filtrar por versión y método.
    final movimientos = widget.moves.where((m) {
      return m.versionGroup == versionActual && m.learnMethod == _metodo;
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
        Text(
          context.tr('Movimientos', 'Moves'),
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),

        // Filtro por versión.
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

        // Filtro por método.
        DropdownButton<String>(
          isExpanded: true,
          value: _metodo,
          items: [
            DropdownMenuItem(
              value: 'level-up',
              child: Text(context.tr('Por nivel', 'Level-up')),
            ),
            DropdownMenuItem(
              value: 'machine',
              child: Text(context.tr('MT', 'TM')),
            ),
            DropdownMenuItem(
              value: 'tutor',
              child: Text(context.tr('Tutor', 'Tutor')),
            ),
            DropdownMenuItem(
              value: 'egg',
              child: Text(context.tr('Huevo', 'Egg')),
            ),
          ],
          onChanged: (valor) {
            setState(() {
              _metodo = valor!;
            });
          },
        ),

        // Ordenación.
        DropdownButton<String>(
          isExpanded: true,
          value: _orden,
          items: [
            DropdownMenuItem(
              value: 'nivel',
              child: Text(context.tr('Ordenar por nivel', 'Sort by level')),
            ),
            DropdownMenuItem(
              value: 'nombre',
              child: Text(context.tr('Ordenar por nombre', 'Sort by name')),
            ),
          ],
          onChanged: (valor) {
            setState(() {
              _orden = valor!;
            });
          },
        ),

        Text('${movimientos.length} ${context.tr('movimientos', 'moves')}'),

        const Divider(),

        // Encabezado de la tabla.
        Row(
          children: [
            Expanded(child: Text(context.tr('Movimiento', 'Move'))),
            Text(context.tr('Nivel', 'Level')),
          ],
        ),

        const Divider(),

        if (movimientos.isEmpty)
          Text(
            context.tr(
              'No hay movimientos para este filtro',
              'No moves for this filter',
            ),
          )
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
                    _metodo == 'level-up' ? '${m.levelLearned}' : '-',
                  ),
                );
              },
            ),
          ),
      ],
    );
  }
}