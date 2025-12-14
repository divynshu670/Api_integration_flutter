import 'package:api_integration/screens/Api_screen.dart';
import 'package:api_integration/service/api_list.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("API Integration Assignment")),
      body: ListView.builder(
        itemCount: apiItems.length,
        itemBuilder: (context, index) {
          final item = apiItems[index];

          return ListTile(
            title: Text(item.title),
            trailing: const Icon(Icons.arrow_forward),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => ApiScreen(apiItem: item)),
              );
            },
          );
        },
      ),
    );
  }
}
