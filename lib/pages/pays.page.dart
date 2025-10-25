import 'package:flutter/material.dart';
import 'package:projetclasse/menu/drawer.widget.dart';
import 'package:shared_preferences/shared_preferences.dart';

class PaysPage extends StatelessWidget {
  late SharedPreferences prefs;

  final List<Map<String, dynamic>> countries = [
    {
      'name': 'France',
      'capital': 'Paris',
      'flag': '🇫🇷',
      'continent': 'Europe',
      'population': '67M',
    },
    {
      'name': 'Japon',
      'capital': 'Tokyo',
      'flag': '🇯🇵',
      'continent': 'Asie',
      'population': '125M',
    },
    {
      'name': 'Italie',
      'capital': 'Rome',
      'flag': '🇮🇹',
      'continent': 'Europe',
      'population': '60M',
    },
    {
      'name': 'Royaume-Uni',
      'capital': 'Londres',
      'flag': '🇬🇧',
      'continent': 'Europe',
      'population': '67M',
    },
    {
      'name': 'EAU',
      'capital': 'Abou Dabi',
      'flag': '🇦🇪',
      'continent': 'Asie',
      'population': '10M',
    },
    {
      'name': 'USA',
      'capital': 'Washington',
      'flag': '🇺🇸',
      'continent': 'Amérique',
      'population': '331M',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: MyDrawer(),
      appBar: AppBar(
        title: Text(
          'Pays du Monde',
          style: TextStyle(
            fontWeight: FontWeight.w600,
            color: Colors.white,
          ),
        ),
        backgroundColor: Color(0xFF1976D2),
        elevation: 0,
      ),
      body: Container(
        decoration: BoxDecoration(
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
              padding: EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Destinations populaires',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF1565C0),
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Explorez les pays du monde entier',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.grey[600],
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: ListView.builder(
                padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                itemCount: countries.length,
                itemBuilder: (context, index) {
                  return _buildCountryCard(context, countries[index]);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCountryCard(BuildContext context, Map<String, dynamic> country) {
    return Container(
      margin: EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 10,
            offset: Offset(0, 5),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(20),
          onTap: () {
            // Handle tap
          },
          child: Padding(
            padding: EdgeInsets.all(16),
            child: Row(
              children: [
                // Flag Circle
                Container(
                  width: 70,
                  height: 70,
                  decoration: BoxDecoration(
                    color: Color(0xFFE3F2FD),
                    shape: BoxShape.circle,
                  ),
                  child: Center(
                    child: Text(
                      country['flag'],
                      style: TextStyle(fontSize: 40),
                    ),
                  ),
                ),
                SizedBox(width: 16),

                // Country Info
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        country['name'],
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF1565C0),
                        ),
                      ),
                      SizedBox(height: 4),
                      Row(
                        children: [
                          Icon(
                            Icons.location_city,
                            size: 16,
                            color: Colors.grey[600],
                          ),
                          SizedBox(width: 4),
                          Text(
                            country['capital'],
                            style: TextStyle(
                              fontSize: 14,
                              color: Colors.grey[600],
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 8),
                      Row(
                        children: [
                          _buildInfoChip(
                            Icons.public,
                            country['continent'],
                          ),
                          SizedBox(width: 8),
                          _buildInfoChip(
                            Icons.people,
                            country['population'],
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                // Arrow
                Icon(
                  Icons.arrow_forward_ios,
                  color: Color(0xFF1976D2),
                  size: 20,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildInfoChip(IconData icon, String text) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: Color(0xFFE3F2FD),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: Color(0xFF1976D2)),
          SizedBox(width: 4),
          Text(
            text,
            style: TextStyle(
              fontSize: 12,
              color: Color(0xFF1976D2),
              fontWeight: FontWeight.w500,
            ),
          ),
        ],

      ),
    );
  }
}