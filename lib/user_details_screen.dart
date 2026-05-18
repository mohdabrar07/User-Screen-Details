import 'package:flutter/material.dart';
import 'models/user_model.dart';

class UserDetailsScreen extends StatelessWidget {
  final User user; 

  const UserDetailsScreen({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('${user.name}\'s Profile'),
        backgroundColor: Theme.of(context).colorScheme.primaryContainer,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header Display Card
            Card(
              color: Colors.blue.shade50,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 30,
                      backgroundColor: Theme.of(context).colorScheme.primary,
                      foregroundColor: Theme.of(context).colorScheme.onPrimary,
                      // FIXED: Removed "const" from TextStyle here because user data is dynamic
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

            // Contact Information Block
            _buildSectionTitle('Contact Details'),
            Card(
              child: Column(
                children: [
                  // FIXED: Changed the non-existent 'parent_view_key' icon to 'badge'
                  ListTile(leading: const Icon(Icons.badge), title: const Text('User ID'), subtitle: Text('${user.id}')),
                  ListTile(leading: const Icon(Icons.email), title: const Text('Email'), subtitle: Text(user.email)),
                  ListTile(leading: const Icon(Icons.phone), title: const Text('Phone'), subtitle: Text(user.phone)),
                  ListTile(leading: const Icon(Icons.language), title: const Text('Website'), subtitle: Text(user.website)),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // Organization Block
            _buildSectionTitle('Company Info'),
            Card(
              child: ListTile(
                leading: const Icon(Icons.business),
                title: const Text('Company Name'),
                subtitle: Text(user.companyName),
              ),
            ),
            const SizedBox(height: 16),

            // Location Details Block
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
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(left: 8.0, bottom: 6.0),
      child: Text(
        title,
        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.blueGrey),
      ),
    );
  }
}