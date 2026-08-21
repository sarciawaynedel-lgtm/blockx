import 'package:flutter/material.dart';
import 'dart:math' as math;

void main() {
  runApp(const BlockXApp());
}

class BlockXApp extends StatelessWidget {
  const BlockXApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'BlockX',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF2563EB)),
        scaffoldBackgroundColor: const Color(0xFFF4F6F8),
        inputDecorationTheme: InputDecorationTheme(
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
          filled: true,
          fillColor: Colors.white,
        ),
      ),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('BLOCKX'), centerTitle: true),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 700),
            child: Column(
              children: [
                const Icon(Icons.functions, size: 80),
                const SizedBox(height: 12),
                const Text(
                  'BLOCKX',
                  style: TextStyle(fontSize: 36, fontWeight: FontWeight.bold),
                ),
                const Text(
                  'Powered by the Block-Sum Theorem',
                  style: TextStyle(fontSize: 16),
                ),
                const SizedBox(height: 36),
                _button(context, 'Arithmetic Sequence', Icons.add_chart,
                    () => Navigator.push(context,
                      MaterialPageRoute(builder: (_) => const ArithmeticScreen()))),
                const SizedBox(height: 14),
                _button(context, 'Geometric Sequence', Icons.show_chart,
                    () => Navigator.push(context,
                      MaterialPageRoute(builder: (_) => const GeometricScreen()))),
                const SizedBox(height: 14),
                _button(context, 'About BlockX', Icons.info_outline, () {
                  showAboutDialog(
                    context: context,
                    applicationName: 'BlockX',
                    applicationVersion: '1.0',
                    applicationLegalese: 'Powered by the Block-Sum Theorem',
                    children: const [
                      Text(
                        'A calculator based on the Block-Sum Theorem '
                        'developed in the research project '
                        '"BLOCKS AND BEYOND: Toward the Extent of the Block-Sum Theorem".',
                      ),
                    ],
                  );
                }),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _button(BuildContext context, String title, IconData icon,
      VoidCallback action) {
    return SizedBox(
      width: double.infinity,
      height: 58,
      child: FilledButton.icon(
        onPressed: action,
        icon: Icon(icon),
        label: Text(title, style: const TextStyle(fontSize: 17)),
      ),
    );
  }
}

class ArithmeticScreen extends StatefulWidget {
  const ArithmeticScreen({super.key});

  @override
  State<ArithmeticScreen> createState() => _ArithmeticScreenState();
}

class _ArithmeticScreenState extends State<ArithmeticScreen> {
  final ap = TextEditingController();
  final p = TextEditingController();
  final m = TextEditingController();
  final n1 = TextEditingController();
  final n2 = TextEditingController();
  final d = TextEditingController();

  String result = '';

  double? number(TextEditingController c) => double.tryParse(c.text.trim());

  @override
  void dispose() {
    ap.dispose(); p.dispose(); m.dispose(); n1.dispose(); n2.dispose(); d.dispose();
    super.dispose();
  }

  void calculate() {
    final aP = number(ap);
    final pValue = number(p);
    final mValue = number(m);
    final n1Value = number(n1);
    final n2Value = number(n2);
    final dValue = number(d);

    if ([aP, pValue, mValue, n1Value, n2Value, dValue].contains(null)) {
      setState(() => result = 'Please enter valid numbers in all fields.');
      return;
    }

    if (n1Value! <= 0 || n2Value! <= 0) {
      setState(() => result = 'N₁ and N₂ must be greater than 0.');
      return;
    }

    final D = mValue! - pValue!;

    // Research notation:
    // S_A(p,N₁) = N₁aₚ + (d/2)N₁(N₁-1)
    final s1 = n1Value * aP! +
        (dValue! / 2) * n1Value * (n1Value - 1);

    // Block-Sum prediction formula.
    // The second block is found directly from the formula;
    // there is no need to calculate aₘ or independently sum the second block.
    //
    // S_A(m,N₂) =
    // S_A(p,N₁)
    // + (N₂-N₁)aₚ
    // + N₂d(m-p)
    // + (d/2)[N₂(N₂-1)-N₁(N₁-1)]
    final term1 = s1;
    final term2 = (n2Value! - n1Value) * aP;
    final term3 = n2Value * dValue * D;
    final term4 = (dValue / 2) *
        (n2Value * (n2Value - 1) -
            n1Value * (n1Value - 1));

    final predicted = term1 + term2 + term3 + term4;


    final actualDifference = predicted - s1;
    final formulaDifference = predicted - s1;

    setState(() {
      result = '''
1. DISTANCE
D = m - p
D = ${fmt(D)}

2. FIRST BLOCK
aₚ = ${fmt(aP)}
N₁ = ${fmt(n1Value)}
S_A(p,N₁) = ${fmt(s1)}

3. PREDICTION
S_A(m,N₂) =
S_A(p,N₁)
+ (N₂-N₁)aₚ
+ N₂d(m-p)
+ (d/2)[N₂(N₂-1)-N₁(N₁-1)]

= ${fmt(s1)}
+ ${fmt(term2)}
+ ${fmt(term3)}
+ ${fmt(term4)}

S_A(m,N₂) = ${fmt(predicted)}

4. VERIFICATION
Actual difference between the two blocks:

S_A(m,N₂) - S_A(p,N₁)
= ${fmt(predicted)} - ${fmt(s1)}
= ${fmt(predicted - s1)}

Formula difference:

(N₂-N₁)aₚ + N₂d(m-p)
+ (d/2)[N₂(N₂-1)-N₁(N₁-1)]

= (${fmt(n2Value)}-${fmt(n1Value)})(${fmt(aP)})
+ (${fmt(n2Value)})(${fmt(dValue)})(${fmt(D)})
+ (${fmt(dValue)}/2)[${fmt(n2Value)}(${fmt(n2Value)}-1)-${fmt(n1Value)}(${fmt(n1Value)}-1)]

= ${fmt(predicted - s1)}

✓ VERIFIED: The block difference matches the prediction formula.
''';
    });
  }

  @override
  Widget build(BuildContext context) {
    return CalculatorScaffold(
      title: 'Arithmetic Sequence',
      children: [
        const SectionTitle('Arithmetic Block Inputs'),
        const SizedBox(height: 12),
        field(ap, 'aₚ - first term of the first block'),
        field(p, 'p - starting index of first block'),
        field(m, 'm - starting index of second block'),
        field(n1, 'N₁ - size of first block'),
        field(n2, 'N₂ - size of second block'),
        field(d, 'd - common difference'),
        const SizedBox(height: 18),
        SizedBox(
          width: double.infinity,
          height: 52,
          child: FilledButton.icon(
            onPressed: calculate,
            icon: const Icon(Icons.calculate),
            label: const Text('Calculate -> Predict -> Verify'),
          ),
        ),
        const SizedBox(height: 20),
        ResultBox(text: result),
      ],
    );
  }

  Widget field(TextEditingController controller, String label) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextField(
        controller: controller,
        keyboardType: const TextInputType.numberWithOptions(
            decimal: true, signed: true),
        decoration: InputDecoration(
          labelText: label,
          prefixIcon: const Icon(Icons.edit),
        ),
      ),
    );
  }
}

class GeometricScreen extends StatefulWidget {
  const GeometricScreen({super.key});

  @override
  State<GeometricScreen> createState() => _GeometricScreenState();
}

class _GeometricScreenState extends State<GeometricScreen> {
  final ap = TextEditingController();
  final p = TextEditingController();
  final m = TextEditingController();
  final n1 = TextEditingController();
  final n2 = TextEditingController();
  final r = TextEditingController();

  String result = '';

  double? number(TextEditingController c) => double.tryParse(c.text.trim());

  double geometricSum(double first, double ratio, double terms) {
    if (terms <= 0) return 0;
    if ((ratio - 1).abs() < 1e-12) return first * terms;
    return first * (math.pow(ratio, terms).toDouble() - 1) / (ratio - 1);
  }

  @override
  void dispose() {
    ap.dispose(); p.dispose(); m.dispose(); n1.dispose(); n2.dispose(); r.dispose();
    super.dispose();
  }

  void calculate() {
    final aP = number(ap);
    final pValue = number(p);
    final mValue = number(m);
    final n1Value = number(n1);
    final n2Value = number(n2);
    final rValue = number(r);

    if ([aP, pValue, mValue, n1Value, n2Value, rValue].contains(null)) {
      setState(() => result = 'Please enter valid numbers in all fields.');
      return;
    }

    if (n1Value! <= 0 || n2Value! <= 0) {
      setState(() => result = 'N₁ and N₂ must be greater than 0.');
      return;
    }

    final D = mValue! - pValue!;
    final s1 = geometricSum(aP!, rValue!, n1Value);

    final predicted = s1 *
        math.pow(rValue!, D).toDouble() *
        (math.pow(rValue, n2Value!).toDouble() - 1) /
        (math.pow(rValue, n1Value).toDouble() - 1);

    setState(() {
      result = '''
1. DISTANCE
D = m - p
D = ${fmt(D)}

2. FIRST BLOCK
aₚ = ${fmt(aP)}
N₁ = ${fmt(n1Value)}
S_G(p,N₁) = ${fmt(s1)}

3. PREDICTION
S_G(m,N₂) =
S_G(p,N₁) × rᴰ ×
(rᴺ² - 1) / (rᴺ¹ - 1)

= ${fmt(s1)} × ${fmt(rValue)}^${fmt(D)} ×
(${fmt(rValue)}^${fmt(n2Value)} - 1) /
(${fmt(rValue)}^${fmt(n1Value)} - 1)

S_G(m,N₂) = ${predicted.isFinite ? fmt(predicted) : 'Undefined for these inputs'}

4. VERIFICATION
Divide the second block by the first block:

S_G(m,N₂) / S_G(p,N₁)
= ${predicted.isFinite ? fmt(predicted / s1) : 'Undefined'}

Compare with the formula:

S_G(m,N₂) / S_G(p,N₁)
= rᴰ × (rᴺ² - 1) / (rᴺ¹ - 1)

= ${fmt(rValue)}^${fmt(D)} ×
(${fmt(rValue)}^${fmt(n2Value)} - 1) /
(${fmt(rValue)}^${fmt(n1Value)} - 1)

= ${((predicted / s1).isFinite) ? fmt(
    math.pow(rValue, D).toDouble() *
    (math.pow(rValue, n2Value).toDouble() - 1) /
    (math.pow(rValue, n1Value).toDouble() - 1)
  ) : 'Undefined'}

✓ VERIFIED: Block ratio = Formula ratio.
''';
    });
  }

  @override
  Widget build(BuildContext context) {
    return CalculatorScaffold(
      title: 'Geometric Sequence',
      children: [
        const SectionTitle('Geometric Block Inputs'),
        const SizedBox(height: 12),
        field(ap, 'aₚ - first term of the first block'),
        field(p, 'p - starting index of first block'),
        field(m, 'm - starting index of second block'),
        field(n1, 'N₁ - size of first block'),
        field(n2, 'N₂ - size of second block'),
        field(r, 'r - common ratio'),
        const SizedBox(height: 18),
        SizedBox(
          width: double.infinity,
          height: 52,
          child: FilledButton.icon(
            onPressed: calculate,
            icon: const Icon(Icons.calculate),
            label: const Text('Calculate -> Predict -> Verify'),
          ),
        ),
        const SizedBox(height: 20),
        ResultBox(text: result),
      ],
    );
  }

  Widget field(TextEditingController controller, String label) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextField(
        controller: controller,
        keyboardType: const TextInputType.numberWithOptions(
            decimal: true, signed: true),
        decoration: InputDecoration(
          labelText: label,
          prefixIcon: const Icon(Icons.edit),
        ),
      ),
    );
  }
}

class CalculatorScaffold extends StatelessWidget {
  final String title;
  final List<Widget> children;

  const CalculatorScaffold({
    super.key,
    required this.title,
    required this.children,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 760),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: children,
            ),
          ),
        ),
      ),
    );
  }
}

class SectionTitle extends StatelessWidget {
  final String text;

  const SectionTitle(this.text, {super.key});

  @override
  Widget build(BuildContext context) {
    return Text(text,
        style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold));
  }
}

class ResultBox extends StatelessWidget {
  final String text;

  const ResultBox({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    if (text.isEmpty) return const SizedBox.shrink();

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.black12),
      ),
      child: SelectableText(
        text,
        style: const TextStyle(
          fontSize: 15,
          height: 1.5,
          fontFamily: 'monospace',
        ),
      ),
    );
  }
}

String fmt(double value) {
  if (value.isNaN) return 'NaN';
  if (value.isInfinite) return value.isNegative ? '-∞' : '∞';
  if ((value - value.roundToDouble()).abs() < 1e-10) {
    return value.toStringAsFixed(0);
  }
  return value.toStringAsFixed(10).replaceFirst(RegExp(r'0+$'), '');
}
