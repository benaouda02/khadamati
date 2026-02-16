import 'package:flutter/material.dart';

class ProviderCard extends StatelessWidget {
  final String name;
  final String job;

  const ProviderCard({
    super.key,
    required this.name,
    required this.job,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      child: ListTile(
        leading: const CircleAvatar(
          backgroundImage: NetworkImage(
            "https://randomuser.me/api/portraits/men/32.jpg",
          ),
        ),
        title: Text(name),
        subtitle: Text(job),
        trailing: const Icon(Icons.star, color: Colors.amber),
      ),
    );
  }
}
