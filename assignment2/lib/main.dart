import 'dart:convert';
import 'dart:async';

/// A mock User class demonstrating null safety.
class User {
  final int id;
  final String name;
  final String? email; // Nullable field (some users might not have an email)

  User({required this.id, required this.name, this.email});

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'],
      name: json['name'],
      email: json['email'], // This can be null, matching our type definition
    );
  }

  @override
  String toString() {
    // Handling the null case cleanly using the null-aware operator (??)
    final emailDisplay = email ?? "No email provided";
    return 'User(ID: $id, Name: $name, Email: $emailDisplay)';
  }
}

/// Simulates a network request to an API using Future and async/await.
Future<String?> fetchMockApiData({required bool shouldSucceed}) async {
  print('Fetching data from mock API...');
  
  // Simulate network latency
  await Future.delayed(const Duration(seconds: 2));

  if (!shouldSucceed) {
    // Simulating an error (e.g., 500 Internal Server Error)
    throw Exception('Failed to connect to the server (Mock 500 Error)');
  }

  // Returning a mock JSON response
  // Note: Bob has a null email, and Charlie is missing the email field entirely
  return '''
  [
    {"id": 1, "name": "Alice", "email": "alice@epicurean.com"},
    {"id": 2, "name": "Bob", "email": null},
    {"id": 3, "name": "Charlie"}
  ]
  ''';
}

/// The main async driver function that handles errors and null cases.
Future<void> runMockApp() async {
  // --- SCENARIO 1: Success with Null Handling ---
  print('\n--- SCENARIO 1: Successful Fetch ---');
  try {
    final String? jsonResponse = await fetchMockApiData(shouldSucceed: true);
    
    // Explicit null check
    if (jsonResponse == null) {
      print('Warning: API returned a null response.');
      return;
    }

    print('Data fetched successfully! Parsing JSON...\n');
    List<dynamic> parsedList = jsonDecode(jsonResponse);

    // Map JSON to Dart Objects
    List<User> users = parsedList.map((json) => User.fromJson(json)).toList();

    // Display users
    print('Users List:');
    for (var user in users) {
      print(' - $user');
    }

  } catch (error) {
    print('Caught an unexpected error: $error');
  }

  // --- SCENARIO 2: Error Handling ---
  print('\n--- SCENARIO 2: Failed Fetch ---');
  try {
    await fetchMockApiData(shouldSucceed: false);
  } catch (error) {
    print('Caught an expected error!');
    print('Error details: $error');
  } finally {
    // Finally block always executes, useful for cleanup
    print('\nAPI simulation finished. Cleaning up resources.');
  }
}

void main() async {
  print('Starting Dart API Mock Program...');
  await runMockApp();
  print('Program exited successfully.');
}
