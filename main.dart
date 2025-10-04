import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

Future<Dog> fetchDog() async {
  final response = await http.get(Uri.parse('https://dog.ceo/api/breeds/image/random'));

  if (response.statusCode == 200) {
    final data = json.decode(response.body);
    return Dog.fromJson(data);
  } else {
    throw Exception('Failed to load dog image');
  }
}

void main(){
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Dog CEO API',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const DogPage(),
    );
  }
}

class Dog {
  final String imageUrl;

  Dog({required this.imageUrl});

  factory Dog.fromJson(Map<String, dynamic> json) {
    return Dog(imageUrl: json['message']);
  }
}

class DogPage extends StatefulWidget {
  const DogPage({super.key});

  @override
  State<DogPage> createState() => _DogPageState();
}

class _DogPageState extends State<DogPage> {
  late Future<Dog> _futureDog;

  void initState() {
    super.initState();
    _futureDog = fetchDog();
  }

  void _refreshDog() {
    setState(() {
      _futureDog = fetchDog();
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Random Dog Image'),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: _refreshDog,
            tooltip: 'Refresh',
          )
        ],
      ),
      body: Center(
        child: FutureBuilder<Dog>(
          future: _futureDog,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const CircularProgressIndicator(); // Loading state
            }
            else if (snapshot.hasError) {
              return Column (
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    'Oops! Something went wrong.',
                    style: TextStyle(fontSize: 18),
                  ),
                  const SizedBox(height: 10),
                  ElevatedButton(
                    onPressed: _refreshDog,
                    child: const Text('Retry'),
                  ),
                ],
              );
            }
            else if (!snapshot.hasData) {
              return const Text('No data found');
            }
            else {
              return Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Image.network(
                      snapshot.data!.imageUrl,
                      height: 250,
                      width: 250,
                      fit: BoxFit.cover,
                    ),
                    const SizedBox(height: 20),
                    ElevatedButton(
                      onPressed: _refreshDog,
                      child: const Text('Fetch Another Dog'),
                    )
                  ],
                ),
              );
            }
          }
        )
      ),
    );
  }
}