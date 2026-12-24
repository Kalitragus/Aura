import 'package:flutter/material.dart';

/// Pittogrammi di Aura: disegni vettoriali su una griglia 120×120, con i
/// colori del tema (chiaro, scuro, alto contrasto). Non suggeriscono emozioni
/// e non indicano mai una diagnosi: il testo accanto resta l'informazione.
enum Pictogram {
  /// Stato d'animo.
  mood,

  /// Farmaci.
  medication,

  /// Dosi non prese.
  missedDoses,

  /// Sensazioni / preavviso.
  senses,

  /// Durata.
  duration,

  /// Confusione.
  confusion,

  /// Il corpo.
  body,

  /// La presenza.
  awareness,

  /// Dopo, riposo.
  rest,

  /// Report per il medico.
  report,

  /// Corpo irrigidito.
  stiff,

  /// Scosse ritmiche.
  jerking,

  /// Irrigidito, poi scosse.
  stiffThenJerking,

  /// Scatto brusco.
  singleJerk,

  /// Corpo molle, caduta.
  limp,

  /// Gesti automatici.
  automatisms;

  /// Figura di una risposta sul corpo (chiave del descrittore), o null.
  static Pictogram? forBodyAnswer(String key) => switch (key) {
        'stiffening' => stiff,
        'jerking_rhythmic' => jerking,
        'stiffen_then_jerk' => stiffThenJerking,
        'single_jerk' => singleJerk,
        'limp_fall' => limp,
        'automatisms' => automatisms,
        _ => null,
      };
}

/// Sempre decorativa: chi la usa mette accanto un testo.
class PictogramView extends StatelessWidget {
  const PictogramView(this.pictogram, {super.key, this.size = 88, this.color});

  final Pictogram pictogram;
  final double size;

  /// Colore pieno; se manca, il viola principale del tema.
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final ink = color ?? scheme.primary;
    return ExcludeSemantics(
      child: CustomPaint(
        size: Size.square(size),
        painter: _PictogramPainter(
          pictogram,
          ink: ink,
          soft: Color.alphaBlend(ink.withValues(alpha: 0.24), scheme.surface),
          paper: scheme.surface,
        ),
      ),
    );
  }
}

class _PictogramPainter extends CustomPainter {
  const _PictogramPainter(this.pictogram,
      {required this.ink, required this.soft, required this.paper});

  final Pictogram pictogram;
  final Color ink;
  final Color soft;
  final Color paper;

  static final Map<String, Path> _cache = {};

  @override
  void paint(Canvas canvas, Size size) {
    canvas.scale(size.width / 120, size.height / 120);
    for (final (style, data) in _shapes[pictogram]!) {
      final path = _cache[data] ??= parseSvgPath(data);
      final paint = Paint()
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round
        ..color = switch (style) { _S.soft => soft, _S.cut => paper, _ => ink };
      if (style.width == 0) {
        canvas.drawPath(path, paint);
        continue;
      }
      paint
        ..style = PaintingStyle.stroke
        ..strokeWidth = style.width;
      canvas.drawPath(style == _S.dashed ? _dash(path) : path, paint);
    }
  }

  static Path _dash(Path source) {
    final out = Path();
    for (final m in source.computeMetrics()) {
      for (var d = 0.0; d < m.length; d += 13) {
        out.addPath(m.extractPath(d, d + 3), Offset.zero);
      }
    }
    return out;
  }

  @override
  bool shouldRepaint(_PictogramPainter old) =>
      old.pictogram != pictogram ||
      old.ink != ink ||
      old.soft != soft ||
      old.paper != paper;
}

/// Legge il sottoinsieme di tracciati SVG usato qui sotto (M L H V C S A Z,
/// assoluti e relativi).
@visibleForTesting
Path parseSvgPath(String data) {
  final tokens = RegExp(r'[A-Za-z]|-?(?:\d*\.\d+|\d+)')
      .allMatches(data)
      .map((m) => m[0]!)
      .toList();
  final path = Path();
  var i = 0;
  var command = '';
  var x = 0.0, y = 0.0, startX = 0.0, startY = 0.0;
  // Secondo punto di controllo dell'ultima curva: `S` parte dal riflesso.
  double? controlX, controlY;
  double next() => double.parse(tokens[i++]);
  while (i < tokens.length) {
    if (RegExp('[A-Za-z]').hasMatch(tokens[i])) command = tokens[i++];
    final relative = command == command.toLowerCase();
    double px() => next() + (relative ? x : 0);
    double py() => next() + (relative ? y : 0);
    switch (command.toUpperCase()) {
      case 'M':
        x = px();
        y = py();
        path.moveTo(x, y);
        startX = x;
        startY = y;
        // Le coppie successive senza comando sono linee.
        command = relative ? 'l' : 'L';
      case 'L':
        x = px();
        y = py();
        path.lineTo(x, y);
      case 'H':
        x = px();
        path.lineTo(x, y);
      case 'V':
        y = py();
        path.lineTo(x, y);
      case 'C':
        final x1 = px(), y1 = py(), x2 = px(), y2 = py();
        final ex = px(), ey = py();
        path.cubicTo(x1, y1, x2, y2, ex, ey);
        x = ex;
        y = ey;
        controlX = x2;
        controlY = y2;
        continue;
      case 'S':
        final x1 = controlX == null ? x : 2 * x - controlX;
        final y1 = controlY == null ? y : 2 * y - controlY;
        final x2 = px(), y2 = py(), ex = px(), ey = py();
        path.cubicTo(x1, y1, x2, y2, ex, ey);
        x = ex;
        y = ey;
        controlX = x2;
        controlY = y2;
        continue;
      case 'A':
        final rx = next(), ry = next(), rotation = next();
        final large = next() == 1, clockwise = next() == 1;
        x = px();
        y = py();
        path.arcToPoint(Offset(x, y),
            radius: Radius.elliptical(rx, ry),
            rotation: rotation,
            largeArc: large,
            clockwise: clockwise);
      case 'Z':
        path.close();
        x = startX;
        y = startY;
      default:
        throw FormatException('Comando non gestito: $command', data);
    }
    controlX = controlY = null;
  }
  return path;
}

/// Tratto (spessore sulla griglia 120) o riempimento (spessore 0).
enum _S {
  fill(0),
  soft(0),
  torso(20),
  smallTorso(15),
  limb(10),
  smallLimb(7),
  line(5),
  cut(5),
  dashed(5);

  const _S(this.width);
  final double width;
}

const Map<Pictogram, List<(_S, String)>> _shapes = {
  Pictogram.mood: [
    (_S.soft, 'M26 60a34 34 0 1 1 68 0a34 34 0 1 1 -68 0z'),
    (_S.fill, 'M44 54a4 4 0 1 1 8 0a4 4 0 1 1 -8 0z'),
    (_S.fill, 'M68 54a4 4 0 1 1 8 0a4 4 0 1 1 -8 0z'),
    (_S.line, 'M46 74h28'),
    (
      _S.line,
      'M8 50c4-10 10-14 10-14M112 50c-4-10-10-14-10-14M8 70c4 10 10 14 10 14M112 70c-4 10-10 14-10 14'
    ),
  ],
  Pictogram.medication: [
    (
      _S.soft,
      'M38 14h44a12 12 0 0 1 12 12v68a12 12 0 0 1 -12 12h-44a12 12 0 0 1 -12 -12v-68a12 12 0 0 1 12 -12z'
    ),
    (_S.fill, 'M34 36a10 10 0 1 1 20 0a10 10 0 1 1 -20 0z'),
    (_S.fill, 'M66 36a10 10 0 1 1 20 0a10 10 0 1 1 -20 0z'),
    (_S.fill, 'M34 60a10 10 0 1 1 20 0a10 10 0 1 1 -20 0z'),
    (_S.fill, 'M34 84a10 10 0 1 1 20 0a10 10 0 1 1 -20 0z'),
    (_S.fill, 'M66 84a10 10 0 1 1 20 0a10 10 0 1 1 -20 0z'),
    (_S.dashed, 'M66 60a10 10 0 1 1 20 0a10 10 0 1 1 -20 0z'),
  ],
  Pictogram.missedDoses: [
    (
      _S.fill,
      'M22 40h0a14 14 0 0 1 14 14v16a14 14 0 0 1 -14 14h0a14 14 0 0 1 -14 -14v-16a14 14 0 0 1 14 -14z'
    ),
    (
      _S.dashed,
      'M60 40h0a14 14 0 0 1 14 14v16a14 14 0 0 1 -14 14h0a14 14 0 0 1 -14 -14v-16a14 14 0 0 1 14 -14z'
    ),
    (
      _S.dashed,
      'M98 40h0a14 14 0 0 1 14 14v16a14 14 0 0 1 -14 14h0a14 14 0 0 1 -14 -14v-16a14 14 0 0 1 14 -14z'
    ),
  ],
  Pictogram.senses: [
    (_S.fill, 'M26 108c0-22 14-32 34-32s34 10 34 32z'),
    (_S.fill, 'M36 44a24 24 0 1 1 48 0a24 24 0 1 1 -48 0z'),
    (_S.line, 'M94 30c6 8 6 20 0 28M104 22c10 12 10 32 0 44'),
    (_S.line, 'M26 30c-6 8-6 20 0 28M16 22c-10 12-10 32 0 44'),
  ],
  Pictogram.duration: [
    (_S.soft, 'M18 62a42 42 0 1 1 84 0a42 42 0 1 1 -84 0z'),
    (_S.fill, 'M60 62V20a42 42 0 0 1 36.400 63z'),
    (_S.line, 'M60 8v8'),
  ],
  Pictogram.confusion: [
    (_S.fill, 'M20 112c0-22 16-30 40-30s40 8 40 30z'),
    (_S.soft, 'M28 42a32 32 0 1 1 64 0a32 32 0 1 1 -64 0z'),
    (
      _S.line,
      'M42 46c-4-20 34-24 36-4 2 18-28 20-28 4 0-12 20-12 20 0 0 8-12 8-12 1'
    ),
  ],
  Pictogram.body: [
    (_S.fill, 'M48 20a12 12 0 1 1 24 0a12 12 0 1 1 -24 0z'),
    (_S.torso, 'M60 44v28'),
    (_S.limb, 'M60 46L36 62M60 46l24 16M60 74L46 106M60 74l14 32'),
    (
      _S.line,
      'M24 50c-5 6-6 12-4 18M96 50c5 6 6 12 4 18M32 94c-4 5-5 10-3 15M88 94c4 5 5 10 3 15'
    ),
  ],
  Pictogram.awareness: [
    (_S.soft, 'M10 38c14-24 86-24 100 0-14 24-86 24-100 0z'),
    (_S.fill, 'M49 38a11 11 0 1 1 22 0a11 11 0 1 1 -22 0z'),
    (_S.line, 'M10 84c14 18 86 18 100 0'),
    (_S.line, 'M32 96l-5 9M60 99v10M88 96l5 9'),
  ],
  Pictogram.rest: [
    (
      _S.soft,
      'M25 66h70a15 15 0 0 1 15 15v0a15 15 0 0 1 -15 15h-70a15 15 0 0 1 -15 -15v0a15 15 0 0 1 15 -15z'
    ),
    (_S.fill, 'M17 58a13 13 0 1 1 26 0a13 13 0 1 1 -26 0z'),
    (_S.fill, 'M48 82c4-16 14-22 26-22 16 0 28 8 32 22z'),
    (_S.line, 'M10 104h100'),
  ],
  Pictogram.report: [
    (
      _S.soft,
      'M34 10h52a10 10 0 0 1 10 10v80a10 10 0 0 1 -10 10h-52a10 10 0 0 1 -10 -10v-80a10 10 0 0 1 10 -10z'
    ),
    (_S.line, 'M40 34h40M40 52h40M40 70h24'),
    (_S.fill, 'M67 86a9 9 0 1 1 18 0a9 9 0 1 1 -18 0z'),
  ],
  Pictogram.stiff: [
    (_S.fill, 'M48 18a12 12 0 1 1 24 0a12 12 0 1 1 -24 0z'),
    (_S.torso, 'M60 42v32'),
    (_S.limb, 'M47 44v32M73 44v32M55 76v32M65 76v32'),
    (_S.line, 'M26 34v68M94 34v68'),
  ],
  Pictogram.jerking: [
    (_S.fill, 'M7 84a11 11 0 1 1 22 0a11 11 0 1 1 -22 0z'),
    (_S.torso, 'M42 86h26'),
    (_S.limb, 'M46 82L38 58l15-13M72 86L88 60l14 26M74 90l22-8 16 14'),
    (_S.line, 'M68 22l7 8-7 8 7 8M100 24l7 8-7 8 7 8M16 38l7 8-7 8 7 8'),
    (_S.line, 'M8 108h104'),
  ],
  Pictogram.stiffThenJerking: [
    (_S.fill, 'M7 20a9 9 0 1 1 18 0a9 9 0 1 1 -18 0z'),
    (_S.smallTorso, 'M36 20h22'),
    (_S.smallLimb, 'M58 17h46M58 24h46'),
    (_S.line, 'M8 36h104'),
    (_S.line, 'M60 45v14M53 53l7 7 7-7'),
    (_S.fill, 'M7 94a9 9 0 1 1 18 0a9 9 0 1 1 -18 0z'),
    (_S.smallTorso, 'M36 95h20'),
    (_S.smallLimb, 'M40 92l-6-17 11-9M58 95l12-19 11 19M60 98l18-6 14 8'),
    (_S.line, 'M92 62l5 6-5 6 5 6M106 70l5 6-5 6 5 6'),
    (_S.line, 'M8 112h104'),
  ],
  Pictogram.singleJerk: [
    (_S.fill, 'M34 22a12 12 0 1 1 24 0a12 12 0 1 1 -24 0z'),
    (_S.torso, 'M46 46v28'),
    (_S.limb, 'M46 48L30 74M46 76l-10 32M46 76l12 32M46 48l26-6 14-26'),
    (_S.dashed, 'M54 54l20 24'),
    (_S.line, 'M88 82c14-10 20-24 18-40M97 50l9-9 8 10'),
  ],
  Pictogram.limp: [
    (_S.fill, 'M6 90a12 12 0 1 1 24 0a12 12 0 1 1 -24 0z'),
    (_S.torso, 'M42 92h28'),
    (_S.limb, 'M44 88l-8 14M72 90l18 8h20M72 96l14 4'),
    (_S.line, 'M8 112h104'),
    (_S.line, 'M22 14c26 0 40 14 40 42M50 46l12 12 12-12'),
  ],
  Pictogram.automatisms: [
    (_S.fill, 'M28 28c10-14 22-16 32-8 10-8 22-6 32 8-14 20-50 20-64 0z'),
    (_S.cut, 'M38 29h44'),
    (_S.line, 'M16 18c-5 6-5 14 0 20M104 18c5 6 5 14 0 20'),
    (
      _S.fill,
      'M52 82h16a9 9 0 0 1 9 9v10a9 9 0 0 1 -9 9h-16a9 9 0 0 1 -9 -9v-10a9 9 0 0 1 9 -9z'
    ),
    (_S.smallLimb, 'M47 84V66M56 82V58M65 82V58M74 84V64'),
    (_S.smallLimb, 'M45 98L33 86'),
    (_S.line, 'M22 66c-7 10-7 24 0 34M98 66c7 10 7 24 0 34'),
  ],
};
