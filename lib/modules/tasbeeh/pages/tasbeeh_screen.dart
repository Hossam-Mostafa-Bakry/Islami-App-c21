
import 'package:material_ui/material_ui.dart';
import 'tasbeeh_counter_screen.dart';

class TasbeehScreen extends StatefulWidget {
  const TasbeehScreen({super.key});

  @override
  State<TasbeehScreen> createState() => _TasbeehScreenState();
}

class _TasbeehScreenState extends State<TasbeehScreen> {

  final List<Map<String, dynamic>> azkar = const [
    {
      'title': 'سبحان الله وبحمده',
      'target': 33,
    },
    {
      'title': 'لا حول ولا قوة إلا بالله',
      'target': 33,
    },
    {
      'title': 'اللهم صل على سيدنا محمد وعلى آله وصحبه وسلم',
      'target': 100,
    },
    {
      'title': 'قراءة قل هو الله أحد',
      'target': 10,
    },
    {
      'title': 'أستغفر الله العظيم',
      'target': 33,
    },
  ];

  Map<String, dynamic>? selectedZekr;

  @override
  Widget build(BuildContext context) {
    if (selectedZekr != null) {
      return TasbeehCounterScreen(
        zekr: selectedZekr!['title'],
        target: selectedZekr!['target'],
       onBack: () {
          setState(() {
       selectedZekr = null;
       } );
        },
      );
    }

    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: const Text('السبحة'),
        backgroundColor: const Color(0xFF202020),
        foregroundColor: Colors.white,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: azkar.length,
        itemBuilder: (context, index) {
          final zekr = azkar[index];

          return GestureDetector(
            onTap: () {
              setState(() {
                selectedZekr = zekr;
              });
            },
            child: Container(
              margin: const EdgeInsets.only(bottom: 16),
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                color: const Color(0xFF202020),
                borderRadius: BorderRadius.circular(25),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    zekr['title'],
                    textAlign: TextAlign.right,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 21,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 15),
                  Text(
                    'الهدف ${zekr['target']} تسبيحة',
                    style: const TextStyle(
                      color: Colors.white70,
                      fontSize: 16,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}


