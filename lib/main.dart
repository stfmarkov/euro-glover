import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Super Glover',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Color.fromARGB(255, 255, 192, 66),
        ),
      ),
      home: const MyHomePage(title: 'Super Glover!'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  double priceInEuros = 0;
  double priceInBGN = 0;
  double clientBillInEuros = 0;
  double clientBillInBGN = 0;

  double changeInBGN = 0;
  double changeInEuros = 0;

  final double exchangeRate = 1.95583;

  // Controllers to manage TextField text
  final priceController = TextEditingController();
  final clientEurosController = TextEditingController();
  final clientBGNController = TextEditingController();

  @override
  void dispose() {
    // Always dispose controllers to avoid memory leaks
    priceController.dispose();
    clientEurosController.dispose();
    clientBGNController.dispose();
    super.dispose();
  }

  void calculatePriceInBGN() {
    priceInBGN = double.parse((priceInEuros * exchangeRate).toStringAsFixed(2));
    if (clientBillInEuros > 0) {
      calculateChangeInEuros();
    }
    if (clientBillInBGN > 0) {
      calculateChangeInBGN();
    }
  }

  void calculateChangeInBGN() {
    changeInBGN = double.parse(
      (clientBillInBGN - priceInBGN).toStringAsFixed(2),
    );
    changeInEuros = double.parse(
      (changeInBGN / exchangeRate).toStringAsFixed(2),
    );
  }

  void calculateChangeInEuros() {
    changeInEuros = double.parse(
      (clientBillInEuros - priceInEuros).toStringAsFixed(2),
    );
    changeInBGN = double.parse(
      (changeInEuros * exchangeRate).toStringAsFixed(2),
    );
  }

  double readValueFromTextField(TextEditingController controller) {
    String value = controller.text.replaceAll(',', '.');

    double doubleValue = double.tryParse(value) ?? 0;

    return double.parse(doubleValue.toStringAsFixed(2));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Expanded(
              flex: 1,
              child: Container(
                width: double.infinity, // full width
                color: Color.fromARGB(255, 255, 192, 66),
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'Super Glover!',
                        style: Theme.of(context).textTheme.headlineLarge
                            ?.copyWith(color: Colors.white)
                            .copyWith(fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            Expanded(
              flex: 3,
              child: Center(
                child: Column(
                  children: [
                    const SizedBox(height: 50),
                    FractionallySizedBox(
                      widthFactor: 0.8, // 80% of parent width
                      child: TextField(
                        controller: priceController,
                        keyboardType: TextInputType.number,
                        onChanged: (value) {
                          setState(() {
                            priceInEuros = readValueFromTextField(priceController);
                            calculatePriceInBGN();
                          });
                        },
                        decoration: InputDecoration(
                          border: OutlineInputBorder(),
                          labelText: 'Цена в евро',
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    Text(
                      'Цена в лева: $priceInBGN',
                      style: Theme.of(context).textTheme.headlineMedium,
                    ),
                    const SizedBox(height: 20),
                    Text(
                      'Клиент:',
                      style: Theme.of(context).textTheme.headlineMedium,
                    ),
                    const SizedBox(height: 20),
                    FractionallySizedBox(
                      widthFactor: 0.8, // 80% of parent width
                      child: TextField(
                        controller: clientEurosController,
                        enabled: clientBillInBGN == 0, // disable if BGN is used
                        keyboardType: TextInputType.number,
                        onChanged: (value) {
                          setState(() {
                            clientBillInEuros = readValueFromTextField(clientEurosController);
                            calculateChangeInEuros();
                          });
                        },
                        decoration: InputDecoration(
                          border: OutlineInputBorder(),
                          labelText: 'В евро',
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    FractionallySizedBox(
                      widthFactor: 0.8, // 80% of parent width
                      child: TextField(
                        controller: clientBGNController,
                        enabled:
                            clientBillInEuros == 0, // disable if Euro is used
                        keyboardType: TextInputType.number,
                        onChanged: (value) {
                          setState(() {
                            clientBillInBGN = readValueFromTextField(clientBGNController);
                            calculateChangeInBGN();
                          });
                        },
                        decoration: InputDecoration(
                          border: OutlineInputBorder(),
                          labelText: 'В лева',
                        ),
                      ),
                    ),

                    const SizedBox(height: 20),
                    Text(
                      'Ресто в евро: $changeInEuros',
                      style: Theme.of(context).textTheme.headlineMedium
                          ?.copyWith(
                            color: changeInEuros < 0
                                ? Colors.red
                                : Colors.green,
                          ),
                    ),

                    const SizedBox(height: 20),
                    Text(
                      'Ресто в лева: $changeInBGN',
                      style: Theme.of(context).textTheme.headlineMedium
                          ?.copyWith(
                            color: changeInBGN < 0 ? Colors.red : Colors.green,
                          ),
                    ),

                    Spacer(),
                    OverflowBar(
                      children: [
                        ElevatedButton(
                          onPressed: () {
                            setState(() {
                              // Clear the text in inputs
                              priceController.clear();
                              clientEurosController.clear();
                              clientBGNController.clear();
                              // Reset state variables
                              clientBillInEuros = 0;
                              clientBillInBGN = 0;
                              priceInEuros = 0;
                              priceInBGN = 0;
                              changeInEuros = 0;
                              changeInBGN = 0;
                            });
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.white,
                            foregroundColor: Colors.black,
                          ),
                          child: Text('Изчисти'),
                        ),
                      ],
                    ),
                    const SizedBox(height: 100),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
