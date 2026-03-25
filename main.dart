import 'package:flutter/material.dart';
import 'dart:math';

//---------------------------------------------
//                    MAIN
//---------------------------------------------
void main() {
  runApp(const FinApp());
}

class FinApp extends StatelessWidget {
  const FinApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "SmartQ Qarzhy",
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.light,
        scaffoldBackgroundColor: Colors.white,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.red,
          brightness: Brightness.light,
        ),
        useMaterial3: true,
      ),
      home: const HomeScreen(),
    );
  }
}

//---------------------------------------------
//                 HOME SCREEN
//---------------------------------------------
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("SmartQ Qarzhy"),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          bigButton(
            context,
            "Учёт расходов",
            Icons.list,
            const ExpenseScreen(),
          ),
          bigButton(
            context,
            "Добавить расход",
            Icons.add_circle,
            const AddExpenseScreen(),
          ),
          bigButton(
            context,
            "Статистика",
            Icons.analytics,
            const StatsScreen(),
          ),
          bigButton(
            context,
            "Игра",
            Icons.videogame_asset,
            const BudgetBattleScreen(),
          ),
          bigButton(
            context,
            "Калькулятор",
            Icons.calculate,
            const CalcScreen(),
          ),
          bigButton(
            context,
            "Курс валют",
            Icons.currency_exchange,
            const CurrencyScreen(),
          ),
          bigButton(
            context,
            "Подписка Pro",
            Icons.workspace_premium,
            const ProScreen(),
          ),
          bigButton(
            context,
            "Техподдержка",
            Icons.support_agent,
            const SupportScreen(),
          ),
          bigButton(
            context,
            "Профиль",
            Icons.person,
            const ProfileScreen(),
          ),
        ],
      ),
    );
  }
}

Widget bigButton(BuildContext context, String title, IconData icon, Widget screen) {
  return Padding(
    padding: const EdgeInsets.only(bottom: 15),
    child: ElevatedButton(
      onPressed: () => Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => screen),
      ),
      style: ElevatedButton.styleFrom(
        minimumSize: const Size(double.infinity, 60),
        backgroundColor: Colors.red,
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon),
          const SizedBox(width: 12),
          Text(title, style: const TextStyle(fontSize: 20)),
        ],
      ),
    ),
  );
}

//---------------------------------------------
//           EXPENSE LIST (DEMO)
//---------------------------------------------
class ExpenseScreen extends StatelessWidget {
  const ExpenseScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Учёт расходов")),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: const [
          ExpenseTile("Дом", 4000),
          ExpenseTile("Учёба", 2700),
          ExpenseTile("Еда", 6200),
        ],
      ),
    );
  }
}

class ExpenseTile extends StatelessWidget {
  final String name;
  final int sum;

  const ExpenseTile(this.name, this.sum, {super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: const Icon(Icons.category),
        title: Text(name),
        trailing: Text("$sum ₸"),
      ),
    );
  }
}

//---------------------------------------------
//             ADD EXPENSE (FORM)
//---------------------------------------------
class AddExpenseScreen extends StatefulWidget {
  const AddExpenseScreen({super.key});

  @override
  State<AddExpenseScreen> createState() => _AddExpenseScreenState();
}

class _AddExpenseScreenState extends State<AddExpenseScreen> {
  final amountCtrl = TextEditingController();
  final noteCtrl = TextEditingController();
  String category = "Еда";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Добавить расход")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            DropdownButtonFormField(
              value: category,
              items: const [
                DropdownMenuItem(value: "Дом", child: Text("Дом")),
                DropdownMenuItem(value: "Учёба", child: Text("Учёба")),
                DropdownMenuItem(value: "Еда", child: Text("Еда")),
              ],
              onChanged: (v) => setState(() => category = v!),
              decoration: const InputDecoration(labelText: "Категория"),
            ),
            TextField(
              controller: amountCtrl,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: "Сумма"),
            ),
            TextField(
              controller: noteCtrl,
              decoration: const InputDecoration(labelText: "Комментарий"),
            ),
            const Spacer(),
            ElevatedButton(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Сохранено!")),
                );
                Navigator.pop(context);
              },
              child: const Text("Добавить"),
            ),
          ],
        ),
      ),
    );
  }
}

//---------------------------------------------
//               STATISTICS
//---------------------------------------------
class StatsScreen extends StatelessWidget {
  const StatsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Статистика")),
      body: const Center(
        child: Text(
          "Графики и диаграммы будут здесь (Demo)",
          style: TextStyle(fontSize: 18),
        ),
      ),
    );
  }
}

//---------------------------------------------
//                CALCULATOR
//---------------------------------------------
class CalcScreen extends StatefulWidget {
  const CalcScreen({super.key});

  @override
  State<CalcScreen> createState() => _CalcScreenState();
}

class _CalcScreenState extends State<CalcScreen> {
  String output = "";

  void press(String value) {
    setState(() {
      if (value == "C") output = "";
      else output += value;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Калькулятор")),
      body: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            width: double.infinity,
            alignment: Alignment.centerRight,
            child: Text(output, style: const TextStyle(fontSize: 38)),
          ),
          Expanded(
            child: GridView.count(
              crossAxisCount: 4,
              children: [
                ...["7","8","9","C","4","5","6","+","1","2","3","-","0",".","=","*"]
                    .map((e) => button(e)),
              ],
            ),
          )
        ],
      ),
    );
  }

  Widget button(String value) {
    return InkWell(
      onTap: () => press(value),
      child: Center(child: Text(value, style: const TextStyle(fontSize: 28))),
    );
  }
}

//---------------------------------------------
//             CURRENCY SCREEN
//---------------------------------------------
class CurrencyScreen extends StatelessWidget {
  const CurrencyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Курс валют")),
      body: const Center(
        child: Text("Демо: фиксированный курс", style: TextStyle(fontSize: 18)),
      ),
    );
  }
}

//---------------------------------------------
//               PRO SUBSCRIPTION
//---------------------------------------------
class ProScreen extends StatelessWidget {
  const ProScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Подписка Pro")),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: const [
          ListTile(
            leading: Icon(Icons.star, color: Colors.red),
            title: Text("Неограниченные категории расходов"),
          ),
          ListTile(
            leading: Icon(Icons.notifications_active, color: Colors.red),
            title: Text("Уведомления о бюджете"),
          ),
          ListTile(
            leading: Icon(Icons.videogame_asset, color: Colors.red),
            title: Text("Полная версия игры"),
          ),
        ],
      ),
    );
  }
}

//---------------------------------------------
//               SUPPORT SCREEN
//---------------------------------------------
class SupportScreen extends StatelessWidget {
  const SupportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Техподдержка")),
      body: const Center(
        child: Text("Пишите: support@smartq.kz"),
      ),
    );
  }
}

//---------------------------------------------
//                 PROFILE
//---------------------------------------------
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Профиль")),
      body: const Center(
        child: Text("Статус: Demo"),
      ),
    );
  }
}

//---------------------------------------------
//          YOUR FIXED BUDGET BATTLE SCREEN
//---------------------------------------------
class BudgetBattleScreen extends StatefulWidget {
  const BudgetBattleScreen({super.key});

  @override
  State<BudgetBattleScreen> createState() => _BudgetBattleScreenState();
}

class _BudgetBattleScreenState extends State<BudgetBattleScreen> {
  double food = 30;
  double rent = 40;
  double transport = 30;
  double totalMoney = 1000;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Budget Battle 💰'),
        centerTitle: true,
      ),
      body: Container(
        padding: const EdgeInsets.all(20),
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF00C986), Color(0xFF003C8F)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Column(
          children: [
            const SizedBox(height: 20),
            Text(
              'Баланс: $${totalMoney.toStringAsFixed(0)}',
              style: const TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),

            SizedBox(
              width: 250,
              height: 250,
              child: Stack(
                children: List.generate(8, (index) {
                  final angle = (index / 8) * 2 * pi;
                  final offset = Offset(
                    100 * cos(angle) + 100,
                    100 * sin(angle) + 100,
                  );
                  final icons = [
                    Icons.home,
                    Icons.directions_car,
                    Icons.fastfood,
                    Icons.local_mall,
                    Icons.attach_money,
                    Icons.favorite,
                    Icons.book,
                    Icons.star,
                  ];
                  return Positioned(
                    left: offset.dx,
                    top: offset.dy,
                    child: CircleAvatar(
                      radius: 20,
                      backgroundColor: Colors.white24,
                      child: Icon(icons[index], color: Colors.white),
                    ),
                  );
                }),
              ),
            ),

            const SizedBox(height: 20),
            const Text('Распредели свой месячный бюджет',
                style: TextStyle(color: Colors.white, fontSize: 18)),
            const SizedBox(height: 20),

            budgetSlider("Еда", Icons.fastfood, Colors.orange, food, (v) => setState(() => food = v)),
            budgetSlider("Аренда", Icons.home, Colors.green, rent, (v) => setState(() => rent = v)),
            budgetSlider("Транспорт", Icons.directions_bus, Colors.purple, transport, (v) => setState(() => transport = v)),

            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                final total = (food + rent + transport).toInt();
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text("Бюджет распределён: $total%")),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: Colors.black,
                minimumSize: const Size(240, 50),
              ),
              child: const Text("Распределить"),
            )
          ],
        ),
      ),
    );
  }

  Widget budgetSlider(
    String name,
    IconData icon,
    Color color,
    double value,
    Function(double) onChanged,
  ) {
    return Row(
      children: [
        Icon(icon, color: Colors.white),
        Expanded(
          child: Slider(
            value: value,
            onChanged: onChanged,
            activeColor: color,
            min: 0,
            max: 100,
          ),
        ),
        Text("${value.toInt()}%", style: const TextStyle(color: Colors.white)),
      ],
    );
  }
}
