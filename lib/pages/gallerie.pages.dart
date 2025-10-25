import 'package:flutter/material.dart';
import 'package:projetclasse/menu/drawer.widget.dart';
import 'package:shared_preferences/shared_preferences.dart';

class GaleriePage extends StatelessWidget {
  late SharedPreferences prefs;

  final List<Map<String, String>> destinations = [
    {

      'image':
      'https://images.unsplash.com/photo-1502602898657-3e91760cbb34?w=800',
      'name': 'Paris',
      'country': 'France'
    },

    {
      'image':
      'https://images.unsplash.com/photo-1554797589-7241bb691973?w=800',
      'name': 'Tokyo',
      'country': 'Japon'
    },
    {
      'image':
      'https://images.unsplash.com/photo-1526481280695-3c720685208b?w=800',
      'name': 'Rome',
      'country': 'Italie'
    },
    {
      'image':
      'https://images.unsplash.com/photo-1505761671935-60b3a7427bad?w=800',
      'name': 'Londres',
      'country': 'Royaume-Uni'
    },
    {
      'image':
      'https://images.unsplash.com/photo-1506744038136-46273834b3fb?w=800',
      'name': 'Dubaï',
      'country': 'EAU'
    },
    {
      'image':
      'https://images.unsplash.com/photo-1534447677768-be436bb09401?w=800',
      'name': 'New York',
      'country': 'USA'
    },
    {
      'image':
      'https://images.unsplash.com/photo-1553163147-622ab57e7c11?w=800',
      'name': 'Marrakech',
      'country': 'Maroc'
    },
    {
      'image':
      'https://images.unsplash.com/photo-1507525428034-b723cf961d3e?w=800',
      'name': 'Bali',
      'country': 'Indonésie'
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: MyDrawer(),
      appBar: AppBar(
        title: Text(
          'Galerie de Voyages',
          style: TextStyle(
            fontWeight: FontWeight.w600,
            color: Colors.white,
          ),
        ),
        backgroundColor: const Color(0xFF1976D2),
        elevation: 0,
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFFE3F2FD),
              Colors.white,
            ],
          ),
        ),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Explorez le monde',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF1565C0),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Découvrez vos prochaines destinations',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.grey[600],
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: GridView.builder(
                padding: const EdgeInsets.all(16),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                  childAspectRatio: 0.75,
                ),
                itemCount: destinations.length,
                itemBuilder: (context, index) {
                  return _buildDestinationCard(
                    context,
                    destinations[index],
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDestinationCard(
      BuildContext context,
      Map<String, String> destination,
      ) {
    return GestureDetector(
      onTap: () {
        // Optionally show details
      },
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 10,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: Stack(
            fit: StackFit.expand,
            children: [
              Image.network(
                destination['image']!,
                fit: BoxFit.cover,
                loadingBuilder: (context, child, progress) {
                  if (progress == null) return child;
                  return Center(
                    child: CircularProgressIndicator(
                      value: progress.expectedTotalBytes != null
                          ? progress.cumulativeBytesLoaded /
                          progress.expectedTotalBytes!
                          : null,
                      color: const Color(0xFF1565C0),
                    ),
                  );
                },
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    color: Colors.grey[300],
                    child: Icon(
                      Icons.landscape,
                      size: 80,
                      color: Colors.grey[400],
                    ),
                  );
                },
              ),
              Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.transparent,
                      Colors.black.withOpacity(0.7),
                    ],
                  ),
                ),
              ),
              Positioned(
                bottom: 16,
                left: 16,
                right: 16,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      destination['name']!,
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        const Icon(
                          Icons.location_on,
                          size: 16,
                          color: Colors.white70,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          destination['country']!,
                          style: const TextStyle(
                            fontSize: 14,
                            color: Colors.white70,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
