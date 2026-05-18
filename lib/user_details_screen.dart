import 'package:flutter/material.dart';
import 'services/api_service.dart';
import 'models/user_model.dart';

class UserDetailsScreen extends StatefulWidget {
  final int userId; // Expects only the ID from the previous screen

  const UserDetailsScreen({super.key, required this.userId});

  @override
  State<UserDetailsScreen> createState() => _UserDetailsScreenState();
}

class _UserDetailsScreenState extends State<UserDetailsScreen> {
  final ApiService apiService = ApiService();
  late Future<User> futureUser;

  @override
  void initState() {
    super.initState();
    futureUser = apiService.fetchSingleUser(widget.userId);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('User Profile Profile')),
      body: FutureBuilder<User>(
        future: futureUser,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.error, color: Colors.red, size: 50),
                  const SizedBox(height: 10),
                  Text('${snapshot.error}'),
                ],
              ),
            );
          }

          if (snapshot.hasData) {
            User user = snapshot.data!;
            return SingleChildScrollView(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Card(
                    color: Colors.blue.shade50,
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Row(
                        children: [
                          CircleAvatar(
                            radius: 30,
                            child: Text(user.name[0], style: const TextStyle(fontSize: 24)),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(user.name, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                                Text('@${user.username}', style: TextStyle(color: Colors.grey.shade700, fontSize: 16)),
                              ],
                            ),
                          )
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),

                  _buildSectionTitle('Contact Details'),
                  Card(
                    child: Column(
                      children: [
                        ListTile(leading: const Icon(Icons.email), title: const Text('Email'), subtitle: Text(user.email)),
                        ListTile(leading: const Icon(Icons.phone), title: const Text('Phone'), subtitle: Text(user.phone)),
                        ListTile(leading: const Icon(Icons.language), title: const Text('Website'), subtitle: Text(user.website)),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),

                  _buildSectionTitle('Company Info'),
                  Card(
                    child: ListTile(
                      leading: const Icon(Icons.business),
                      title: const Text('Company Name'),
                      subtitle: Text(user.companyName),
                    ),
                  ),
                  const SizedBox(height: 16),

                  _buildSectionTitle('Location Metadata'),
                  Card(
                    child: Column(
                      children: [
                        ListTile(leading: const Icon(Icons.location_on), title: const Text('Address'), subtitle: Text(user.addressSuiteAndStreet)),
                        ListTile(
                          leading: const Icon(Icons.map),
                          title: const Text('GPS Coordinates'),
                          subtitle: Text('Lat: ${user.lat} | Lng: ${user.lng}'),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          }

          return const Center(child: Text('No Profile Data Available.'));
        },
      ),
    );
  }

Widget _buildSectionTitle(String title) {
  return Padding(
    padding: const EdgeInsets.only(left: 8.0, bottom: 6.0),
    child: Text(
      title,
      style: const TextStyle(
        fontSize: 16, 
        fontWeight: FontWeight.bold, 
        color: Colors.blueGrey
      ),
    ),
  );
}
}