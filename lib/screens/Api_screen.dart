import 'package:api_integration/screens/generic_item_card.dart';
import 'package:api_integration/screens/home_controller.dart';
import 'package:flutter/material.dart';
import '../service/api_item.dart';
import '../service/api_service.dart';

class ApiScreen extends StatefulWidget {
  final ApiItem apiItem;

  const ApiScreen({super.key, required this.apiItem});

  @override
  State<ApiScreen> createState() => _ApiScreenState();
}

class _ApiScreenState extends State<ApiScreen> {
  late HomeController controller;

  @override
  void initState() {
    super.initState();
    controller = HomeController(ApiService());
    controller.callApi(widget.apiItem);
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.apiItem.title)),
      body: AnimatedBuilder(
        animation: controller,
        builder: (context, _) {
          // Loading state
          if (controller.loading) {
            return const Center(child: CircularProgressIndicator());
          }

          // Error state
          if (controller.error != null) {
            return Center(
              child: Text(
                controller.error!,
                style: const TextStyle(color: Colors.red),
              ),
            );
          }

          final data = controller.data;

          if (data == null) {
            return const Center(child: Text("No data found"));
          }

          // normalize data
          if (data is List) {
            if (data.isEmpty) {
              return const Center(child: Text("No data found"));
            }

            return ListView.builder(
              itemCount: data.length,
              itemBuilder: (context, index) {
                return Card(
                  margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: GenericItemCard(data: (data[index] as dynamic).toJson()),
                  ),
                );
              },
            );
          }

          return const Center(child: Text("No data found"));
        },
      ),
    );
  }
}
