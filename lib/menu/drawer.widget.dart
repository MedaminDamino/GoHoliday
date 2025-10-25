import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class MyDrawer extends StatelessWidget {
  late SharedPreferences prefs;

  // 🔹 Function to handle logout
  Future<void> _onDeconnexion(BuildContext context) async {
    prefs = await SharedPreferences.getInstance();
    prefs.setBool('Connecte', false);
    Navigator.pushNamedAndRemoveUntil(
      context,
      '/inscription',
          (Route<dynamic> route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      width: 280,
      child: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFFBBDEFB), Color(0xFFE3F2FD)],
          ),
        ),
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            // 🔹 Modern Header
            Stack(
              clipBehavior: Clip.none,
              children: [
                Container(
                  height: 180,
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      colors: [Color(0xFF1976D2), Color(0xFF2196F3)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.only(
                      bottomLeft: Radius.circular(30),
                      bottomRight: Radius.circular(30),
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black26,
                        blurRadius: 12,
                        offset: Offset(0, 6),
                      ),
                    ],
                  ),
                ),
                Positioned(
                  top: 50,
                  left: 0,
                  right: 0,
                  child: Column(
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.white, width: 3),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black26,
                              blurRadius: 10,
                              offset: Offset(0, 4),
                            ),
                          ],
                        ),
                        child: const CircleAvatar(
                          radius: 35,
                          backgroundImage: NetworkImage(
                            'https://images.unsplash.com/photo-1502685104226-ee32379fefbe',
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                      const Text(
                        'GoHoliday 🌍',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 0.5,
                        ),
                      ),
                    ],

                  ),
                ),
              ],
            ),
            const SizedBox(height: 40),

            // 🔹 Navigation Items
            _buildDrawerItem(
              context,
              icon: Icons.home_rounded,
              title: 'Accueil',
              route: '/home',
            ),
            _buildDrawerItem(
              context,
              icon: Icons.wb_sunny_rounded,
              title: 'Météo',
              route: '/meteo',
            ),
            _buildDrawerItem(
              context,
              icon: Icons.photo_library_rounded,
              title: 'Galerie',
              route: '/gallerie',
            ),
            _buildDrawerItem(
              context,
              icon: Icons.public_rounded,
              title: 'Pays',
              route: '/pays',
            ),
            _buildDrawerItem(
              context,
              icon: Icons.contact_mail_rounded,
              title: 'Contact',
              route: '/contact',
            ),

            const Divider(
              height: 28,
              thickness: 1,
              color: Color(0xFFBBDEFB),
              indent: 20,
              endIndent: 20,
            ),

            _buildDrawerItem(
              context,
              icon: Icons.settings_rounded,
              title: 'Paramètres',
              route: '/parameters',
            ),

            const SizedBox(height: 30),

            // 🔴 Logout button
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.redAccent.shade700,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                  padding:
                  const EdgeInsets.symmetric(vertical: 14, horizontal: 18),
                  elevation: 6,
                ),
                onPressed: () async {
                  final confirm = await showDialog<bool>(
                    context: context,
                    builder: (ctx) => AlertDialog(
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16)),
                      title: const Text(
                        'Déconnexion',
                        style: TextStyle(
                            fontWeight: FontWeight.bold, color: Colors.red),
                      ),
                      content: const Text(
                        'Voulez-vous vraiment vous déconnecter ?',
                        style: TextStyle(fontSize: 15),
                      ),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.pop(ctx, false),
                          child: const Text('Annuler'),
                        ),
                        ElevatedButton(
                          onPressed: () => Navigator.pop(ctx, true),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.redAccent,
                          ),
                          child: const Text('Oui'),
                        ),
                      ],
                    ),
                  );

                  if (confirm == true) {
                    await _onDeconnexion(context);
                  }
                },
                icon: const Icon(Icons.logout_rounded, size: 22),
                label: const Text(
                  'Déconnexion',
                  style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Colors.white),
                ),
              ),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  // 🔹 Drawer item with modern design
  Widget _buildDrawerItem(
      BuildContext context, {
        required IconData icon,
        required String title,
        required String route,
      }) {
    return InkWell(
      borderRadius: BorderRadius.circular(16),
      onTap: () {
        Navigator.pop(context);
        Navigator.pushNamed(context, route);
      },
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          color: Colors.white.withOpacity(0.7),
          boxShadow: [
            BoxShadow(
              color: Colors.blue.withOpacity(0.08),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: ListTile(
          leading: Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: const Color(0xFF1976D2).withOpacity(0.12),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: const Color(0xFF1976D2)),
          ),
          title: Text(
            title,
            style: const TextStyle(
              color: Color(0xFF1565C0),
              fontSize: 16,
              fontWeight: FontWeight.w500,
              letterSpacing: 0.3,
            ),
          ),
          trailing: const Icon(
            Icons.arrow_forward_ios_rounded,
            color: Color(0xFF1976D2),
            size: 16,
          ),
        ),
      ),
    );
  }
}
