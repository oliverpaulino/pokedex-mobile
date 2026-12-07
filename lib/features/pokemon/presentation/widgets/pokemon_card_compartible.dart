import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

import '../../../../core/localization/idioma.dart';
import '../../domain/entities.dart';
import '../../domain/pokemon_detail.dart';

class PokemonCardCompartible extends StatefulWidget {
  final String nombre;
  final int numero;
  final List<PokemonType> tipos;
  final Widget imagen;
  final PokemonDetailStats? stats;

  const PokemonCardCompartible({
    super.key,
    required this.nombre,
    required this.numero,
    required this.tipos,
    required this.imagen,
    this.stats,
  });

  @override
  State<PokemonCardCompartible> createState() => _PokemonCardCompartibleState();
}

class _PokemonCardCompartibleState extends State<PokemonCardCompartible> {
  final GlobalKey _cardKey = GlobalKey();

  bool _compartiendo = false;

  // Convertir la tarjeta en una imagen PNG y compartirla.
  Future<void> _compartir(BuildContext buttonContext) async {
    if (_compartiendo) return;

    setState(() {
      _compartiendo = true;
    });

    try {
      await WidgetsBinding.instance.endOfFrame;

      if (!mounted) return;

      // Obtener la tarjeta renderizada.
      final boundary =
          _cardKey.currentContext?.findRenderObject() as RenderRepaintBoundary?;

      if (boundary == null) {
        throw StateError('Tarjeta no disponible');
      }

      final imagen = await boundary.toImage(
        pixelRatio: 2,
      );

      try {
        final datos = await imagen.toByteData(
          format: ui.ImageByteFormat.png,
        );

        if (datos == null) {
          throw StateError('No se pudo generar el PNG');
        }

        // Obtener el directorio temporal.
        final directorio = await getTemporaryDirectory();

        final archivo = File(
          '${directorio.path}/pokemon-${widget.numero}.png',
        );

        // Guardar físicamente la imagen.
        await archivo.writeAsBytes(
          datos.buffer.asUint8List(
            datos.offsetInBytes,
            datos.lengthInBytes,
          ),
          flush: true,
        );

        if (!mounted || !buttonContext.mounted) return;

        final boton = buttonContext.findRenderObject() as RenderBox?;

        final origen = boton != null && boton.hasSize
            ? boton.localToGlobal(Offset.zero) & boton.size
            : null;

        // Compartir el archivo PNG.

        await SharePlus.instance.share(
          ShareParams(
            files: [
              XFile(
                archivo.path,
                mimeType: 'image/png',
              ),
            ],
            sharePositionOrigin: origen,
          ),
        );
      } finally {
        imagen.dispose();
      }
    } catch (_) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            context.tr(
              'No se pudo compartir el Pokémon',
              'Could not share Pokémon',
            ),
          ),
        ),
      );
    } finally {
      if (mounted) {
        setState(() {
          _compartiendo = false;
        });
      }
    }
  }

  // Tarjeta pequeña reutilizable para cada estadística.
  Widget _estadistica(
    String nombre,
    int valor,
    MaterialColor paleta,
  ) {
    final tema = Theme.of(context);
    final oscuro = tema.brightness == Brightness.dark;
    final color = oscuro ? paleta.shade300 : paleta.shade900;

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: tema.colorScheme.surface,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            nombre,
            style: tema.textTheme.bodySmall,
          ),
          const SizedBox(height: 4),
          Text(
            '$valor',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
          const SizedBox(height: 6),
          LinearProgressIndicator(
            value: (valor / 255).clamp(0.0, 1.0).toDouble(),
            color: color,
            backgroundColor: color.withValues(alpha: 0.15),
            borderRadius: BorderRadius.circular(10),
            minHeight: 5,
          ),
        ],
      ),
    );
  }

  // Distribuir las seis estadísticas del Pokémon.
  Widget _mostrarEstadisticas(PokemonDetailStats stats) {
    final estadisticas = [
      (
        nombre: context.tr('PS', 'HP'),
        valor: stats.hp,
        color: Colors.green,
      ),
      (
        nombre: context.tr('Ataque', 'Attack'),
        valor: stats.attack,
        color: Colors.deepOrange,
      ),
      (
        nombre: context.tr('Defensa', 'Defense'),
        valor: stats.defense,
        color: Colors.amber,
      ),
      (
        nombre: context.tr('Ataque especial', 'Sp. Attack'),
        valor: stats.specialAttack,
        color: Colors.blue,
      ),
      (
        nombre: context.tr('Defensa especial', 'Sp. Defense'),
        valor: stats.specialDefense,
        color: Colors.purple,
      ),
      (
        nombre: context.tr('Velocidad', 'Speed'),
        valor: stats.speed,
        color: Colors.pink,
      ),
    ];

    return LayoutBuilder(
      builder: (context, constraints) {
        final ancho = constraints.maxWidth < 240
            ? constraints.maxWidth
            : (constraints.maxWidth - 8) / 2;

        return Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final stat in estadisticas)
              SizedBox(
                width: ancho,
                child: _estadistica(
                  stat.nombre,
                  stat.valor,
                  stat.color,
                ),
              ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);
    final stats = widget.stats;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Solo lo que está dentro del RepaintBoundary
        // aparecerá en la imagen compartida.
        RepaintBoundary(
          key: _cardKey,
          child: Material(
            color: tema.colorScheme.surfaceContainerHighest,
            borderRadius: BorderRadius.circular(20),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  // Encabezado de la tarjeta.
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Flexible(
                        child: Text(
                          'POKÉDEX',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      Text(
                        '#${widget.numero.toString().padLeft(4, '0')}',
                      ),
                    ],
                  ),

                  const SizedBox(height: 12),

                  // Imagen normal, shiny o variante.
                  SizedBox(
                    height: 220,
                    child: widget.imagen,
                  ),

                  const SizedBox(height: 12),

                  // Nombre del Pokémon.
                  Text(
                    widget.nombre.toUpperCase(),
                    style: tema.textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.center,
                  ),

                  const SizedBox(height: 8),

                  // Tipos del Pokémon.
                  Wrap(
                    alignment: WrapAlignment.center,
                    spacing: 8,
                    runSpacing: 4,
                    children: widget.tipos.map((tipo) {
                      return Chip(
                        label: Text(tipo.name),
                      );
                    }).toList(),
                  ),

                  // Estadísticas individuales.
                  if (stats != null) ...[
                    const Divider(),
                    Text(
                      context.tr(
                        'Estadísticas base',
                        'Base stats',
                      ),
                      style: tema.textTheme.titleMedium,
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 12),
                    _mostrarEstadisticas(stats),
                  ],
                ],
              ),
            ),
          ),
        ),

        const SizedBox(height: 12),

        // El botón queda fuera de la imagen compartida.
        Builder(
          builder: (buttonContext) {
            return FilledButton.icon(
              onPressed: _compartiendo ? null : () => _compartir(buttonContext),
              icon: Icon(
                _compartiendo ? Icons.hourglass_empty : Icons.share,
              ),
              label: Text(
                _compartiendo
                    ? context.tr(
                        'Preparando imagen...',
                        'Preparing image...',
                      )
                    : context.tr(
                        'Compartir Pokémon',
                        'Share Pokémon',
                      ),
              ),
            );
          },
        ),
      ],
    );
  }
}
