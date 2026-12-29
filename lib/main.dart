import 'package:flutter/material.dart';

void main() => runApp(const SmartEarnApp());

const blue = Color(0xFF0D47A1);
const lightBlue = Color(0xFF1976D2);
const silver = Color(0xFFECEFF1);

class SmartEarnApp extends StatefulWidget {
  const SmartEarnApp({super.key});
  @override
  State<SmartEarnApp> createState() => _SmartEarnAppState();
}

class _SmartEarnAppState extends State<SmartEarnApp> {
  String lang = 'ar';
  int page = 0;
  int points = 0;
  final List<String> earnings = [];
  final TextEditingController amount = TextEditingController();
  final TextEditingController question = TextEditingController();
  final TextEditingController country = TextEditingController();
  final TextEditingController age = TextEditingController();
  final TextEditingController job = TextEditingController();
  final TextEditingController interests = TextEditingController();
  String answer = '';

  static const t = {
    'ar': ['الرئيسية','المساعد الذكي','الألعاب','سجل الأرباح','الملف الشخصي','مرحباً بك في Smart Earn AI','نقاطي','اسأل المساعد','اكتب سؤالك هنا','أضف ربحاً','المبلغ باليورو €','إضافة','اضغط على النجمة لجمع النقاط','لا توجد أرباح مسجلة بعد','اللغة','الاسم','عماد'],
    'fr': ['Accueil','Assistant IA','Jeux','Revenus','Profil','Bienvenue sur Smart Earn AI','Mes points','Demander','Écrivez votre question','Ajouter un revenu','Montant en euros €','Ajouter','Touchez l’étoile pour gagner des points','Aucun revenu enregistré','Langue','Nom','Imad'],
    'en': ['Home','AI Assistant','Games','Earnings','Profile','Welcome to Smart Earn AI','My points','Ask','Type your question','Add earning','Amount in euros €','Add','Tap the star to collect points','No earnings recorded yet','Language','Name','Imad'],
  };
  List<String> get s => t[lang]!;

  void ask() {
    final q = question.text.trim();
    final known = <String>[
      if (country.text.trim().isNotEmpty) 'البلد: ${country.text.trim()}',
      if (age.text.trim().isNotEmpty) 'العمر: ${age.text.trim()}',
      if (job.text.trim().isNotEmpty) 'المهنة: ${job.text.trim()}',
      if (interests.text.trim().isNotEmpty) 'الاهتمامات: ${interests.text.trim()}',
    ];
    setState(() {
      if (q.isEmpty) {
        answer = 'اكتب سؤال الاستطلاع أولاً، وسأشرحه لك بالعربية.';
      } else if (known.isEmpty) {
        answer = 'شرح السؤال: "$q"\nتنبيه: ملفك الشخصي فارغ، لذلك لا أستطيع اقتراح إجابة حقيقية. املأ معلوماتك الحقيقية أولاً، والقرار النهائي لك قبل الإرسال. لا تختر إجابة غير صحيحة.';
      } else {
        answer = 'شرح السؤال: "$q"\nمن معلومات ملفك الحقيقية فقط: ${known.join('، ')}.\nإذا لم تطابق هذه المعلومات السؤال، فلا أستطيع اقتراح إجابة مؤكدة. راجع بنفسك، والقرار النهائي لك قبل الإرسال.';
      }
    });
  }

  Widget card(Widget child) => Card(
        color: silver,
        elevation: 3,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: Padding(padding: const EdgeInsets.all(16), child: child),
      );

  Widget body() {
    switch (page) {
      case 1:
        return ListView(padding: const EdgeInsets.all(16), children: [
          card(Column(children: [
            const Icon(Icons.smart_toy, size: 64, color: blue),
            TextField(controller: question, decoration: InputDecoration(labelText: s[8])),
            const SizedBox(height: 12),
            ElevatedButton(onPressed: ask, child: Text(s[7])),
            const SizedBox(height: 12),
            Text(answer, style: const TextStyle(fontSize: 16)),
          ])),
        ]);
      case 2:
        return Center(child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
          Text(s[12], style: const TextStyle(fontSize: 18)),
          const SizedBox(height: 20),
          IconButton(
            iconSize: 110,
            icon: const Icon(Icons.star, color: Colors.amber),
            onPressed: () => setState(() => points += 10),
          ),
          Text('${s[6]}: $points', style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: blue)),
        ]));
      case 3:
        return ListView(padding: const EdgeInsets.all(16), children: [
          card(Column(children: [
            Text(s[9], style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            TextField(controller: amount, keyboardType: TextInputType.number, decoration: InputDecoration(labelText: s[10])),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: () {
                if (amount.text.trim().isEmpty) return;
                setState(() { earnings.add('${amount.text.trim()} €'); amount.clear(); });
              },
              child: Text(s[11]),
            ),
          ])),
          const SizedBox(height: 12),
          if (earnings.isEmpty) Text(s[13]),
          ...earnings.map((e) => card(ListTile(leading: const Icon(Icons.payments, color: blue), title: Text(e)))),
        ]);
      case 4:
        return ListView(padding: const EdgeInsets.all(16), children: [
          card(Column(children: [
            const CircleAvatar(radius: 42, backgroundColor: blue, child: Icon(Icons.person, size: 48, color: Colors.white)),
            const SizedBox(height: 12),
            Text('${s[15]}: ${s[16]}', style: const TextStyle(fontSize: 20)),
            Text('${s[6]}: $points'),
            TextField(controller: country, decoration: const InputDecoration(labelText: 'البلد / Pays / Country')),
            TextField(controller: age, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'العمر / Âge / Age')),
            TextField(controller: job, decoration: const InputDecoration(labelText: 'المهنة / Profession / Job')),
            TextField(controller: interests, decoration: const InputDecoration(labelText: 'الاهتمامات / Intérêts / Interests')),
            const SizedBox(height: 16),
            Text(s[14], style: const TextStyle(fontWeight: FontWeight.bold)),
            Wrap(spacing: 8, children: [
              ChoiceChip(label: const Text('العربية'), selected: lang == 'ar', onSelected: (_) => setState(() => lang = 'ar')),
              ChoiceChip(label: const Text('Français'), selected: lang == 'fr', onSelected: (_) => setState(() => lang = 'fr')),
              ChoiceChip(label: const Text('English'), selected: lang == 'en', onSelected: (_) => setState(() => lang = 'en')),
            ]),
          ])),
        ]);
      default:
        return ListView(padding: const EdgeInsets.all(16), children: [
          card(Column(children: [
            const Icon(Icons.auto_awesome, size: 72, color: blue),
            Text(s[5], textAlign: TextAlign.center, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: blue)),
            const SizedBox(height: 12),
            Text('${s[6]}: $points', style: const TextStyle(fontSize: 20)),
          ])),
          const SizedBox(height: 12),
          card(ListTile(leading: const Icon(Icons.games, color: lightBlue), title: Text(s[2]), onTap: () => setState(() => page = 2))),
          card(ListTile(leading: const Icon(Icons.smart_toy, color: lightBlue), title: Text(s[1]), onTap: () => setState(() => page = 1))),
          card(ListTile(leading: const Icon(Icons.account_balance_wallet, color: lightBlue), title: Text(s[3]), onTap: () => setState(() => page = 3))),
        ]);
    }
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Smart Earn AI',
      theme: ThemeData(colorSchemeSeed: blue, useMaterial3: true),
      home: Directionality(
        textDirection: lang == 'ar' ? TextDirection.rtl : TextDirection.ltr,
        child: Scaffold(
          appBar: AppBar(backgroundColor: blue, foregroundColor: Colors.white, title: const Text('Smart Earn AI')),
          body: body(),
          bottomNavigationBar: NavigationBar(
            selectedIndex: page,
            onDestinationSelected: (i) => setState(() => page = i),
            destinations: [
              NavigationDestination(icon: const Icon(Icons.home), label: s[0]),
              NavigationDestination(icon: const Icon(Icons.smart_toy), label: s[1]),
              NavigationDestination(icon: const Icon(Icons.games), label: s[2]),
              NavigationDestination(icon: const Icon(Icons.payments), label: s[3]),
              NavigationDestination(icon: const Icon(Icons.person), label: s[4]),
            ],
          ),
        ),
      ),
    );
  }
}
