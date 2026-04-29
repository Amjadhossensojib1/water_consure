import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _glassCountTEController =
  TextEditingController(text: '1');

  int count = 0;
  List<WaterConsume> waterConsumeList = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Home'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            /// tap container
            GestureDetector(
              onTap: _addWaterConsume,
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(50),
                  border: Border.all(color: Colors.amber, width: 8),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(24.0),
                  child: Column(
                    children: const [
                      Icon(Icons.water_drop_outlined, size: 32),
                      Text('Top Here')
                    ],
                  ),
                ),
              ),
            ),

            SizedBox(
              width: 60,
              child: TextField(
                controller: _glassCountTEController,
                textAlign: TextAlign.center,
                keyboardType: TextInputType.number,
              ),
            ),

            SizedBox(height: 16),

            const Text("History"),
            Text("Total : ${_getTotalWaterConsureCount()}"),

            ListView.builder(
                primary: false,
                shrinkWrap: true,
                itemCount: waterConsumeList.length,
                itemBuilder: (context, index) {
                  final item = waterConsumeList[index];

                  return ListTile(
                    title: Text('${item.glassCount} Glass'),
                    leading: Icon(Icons.access_time),
                    subtitle: Text(item.time.toString()),
                  );
                })
          ],
        ),
      ),
    );
  }

  /// add item
  void _addWaterConsume() {
    int glass = int.tryParse(_glassCountTEController.text) ?? 1;

    waterConsumeList.add(
      WaterConsume(
        glassCount: glass,
        time: DateTime.now(),
      ),
    );

    setState(() {});
  }

  /// total
  int _getTotalWaterConsureCount() {
    int total = 0;

    for (WaterConsume item in waterConsumeList) {
      total += item.glassCount;
    }

    return total;
  }
}

class WaterConsume {
  final int glassCount;
  final DateTime time;

  WaterConsume({
    required this.glassCount,
    required this.time,
  });
}