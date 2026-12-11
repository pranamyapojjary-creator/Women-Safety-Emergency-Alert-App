import 'package:flutter/material.dart';

class ContactsScreen extends StatelessWidget {
  const ContactsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Emergency Contacts'),
        backgroundColor: Colors.pink,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const Icon(
              Icons.contact_phone,
              size: 70,
              color: Colors.pink,
            ),
            const SizedBox(height: 20),
            const Text(
              'Emergency Contacts',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 20),
            const ListTile(
              leading: Icon(Icons.local_police, color: Colors.pink),
              title: Text('Police'),
              subtitle: Text('Emergency number: 112'),
            ),
            const ListTile(
              leading: Icon(Icons.local_hospital, color: Colors.pink),
              title: Text('Ambulance'),
              subtitle: Text('Emergency number: 108'),
            ),
            const ListTile(
              leading: Icon(Icons.security, color: Colors.pink),
              title: Text('Women Helpline'),
              subtitle: Text('Emergency number: 181'),
            ),
          ],
        ),
      ),
    );
  }
}