import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

void main() {
  runApp(const MyApp());
}

/// ------------------------------
/// CONSTANTS - APIs
/// ------------------------------
class ApiConstants {
  static const baseUrl = "https://jsonplaceholder.typicode.com";

  static const apis = [
    {"title": "Posts", "url": "$baseUrl/posts"},
    {"title": "Single Post", "url": "$baseUrl/posts/1"},
    {"title": "Comments", "url": "$baseUrl/comments"},
    {"title": "Post Comments", "url": "$baseUrl/posts/1/comments"},
    {"title": "Albums", "url": "$baseUrl/albums"},
    {"title": "Photos", "url": "$baseUrl/photos"},
    {"title": "Todos", "url": "$baseUrl/todos"},
    {"title": "Single Todo", "url": "$baseUrl/todos/1"},
    {"title": "Users", "url": "$baseUrl/users"},
    {"title": "Single User", "url": "$baseUrl/users/1"},
    {"title": "User Posts", "url": "$baseUrl/users/1/posts"},
    {"title": "User Albums", "url": "$baseUrl/users/1/albums"},
    {"title": "User Todos", "url": "$baseUrl/users/1/todos"},
    {"title": "User Comments", "url": "$baseUrl/comments?postId=1"},
    {"title": "Limited Posts", "url": "$baseUrl/posts?_limit=5"},
  ];
}

/// ------------------------------
/// APP ROOT
/// ------------------------------
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'API Integration',
      debugShowCheckedModeBanner: false,
      home: const HomeScreen(),
    );
  }
}

/// ------------------------------
/// HOME SCREEN
/// ------------------------------
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("API Integration Assignment")),
      body: ListView.builder(
        itemCount: ApiConstants.apis.length,
        itemBuilder: (context, index) {
          final api = ApiConstants.apis[index];
          return ListTile(
            title: Text(api["title"]!),
            trailing: const Icon(Icons.arrow_forward),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => ApiScreen(
                    title: api["title"]!,
                    url: api["url"]!,
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}

/// ------------------------------
/// GENERIC API SCREEN
/// ------------------------------
class ApiScreen extends StatefulWidget {
  final String title;
  final String url;

  const ApiScreen({super.key, required this.title, required this.url});

  @override
  State<ApiScreen> createState() => _ApiScreenState();
}

class _ApiScreenState extends State<ApiScreen> {
  late Future<dynamic> apiResponse;

  @override
  void initState() {
    super.initState();
    apiResponse = fetchData();
  }

  Future<dynamic> fetchData() async {
    final response = await http.get(Uri.parse(widget.url));
    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception("Failed to load data");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.title)),
      body: FutureBuilder(
        future: apiResponse,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(child: Text("Error: ${snapshot.error}"));
          }

          final data = snapshot.data;

          if (data is List) {
            return ListView.builder(
              itemCount: data.length,
              itemBuilder: (context, index) {
                final item = data[index];
                return Card(
                  margin: const EdgeInsets.all(8),
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Text(
                      item.toString(),
                      style: const TextStyle(fontSize: 14),
                    ),
                  ),
                );
              },
            );
          } else {
            return Padding(
              padding: const EdgeInsets.all(12),
              child: Text(
                data.toString(),
                style: const TextStyle(fontSize: 14),
              ),
            );
          }
        },
      ),
    );
  }
}
