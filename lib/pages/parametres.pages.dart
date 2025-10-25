import 'package:flutter/material.dart';
import 'package:projetclasse/menu/drawer.widget.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ParametersPage extends StatelessWidget {
  late SharedPreferences prefs;

  final Color primaryBlue = const Color(0xFF1976D2);
  final Color lightBlue = const Color(0xFFE3F2FD);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: MyDrawer(),
      appBar: AppBar(
        title: const Text(
          'Paramètres',
          style: TextStyle(fontWeight: FontWeight.w600, color: Colors.white),
        ),
        backgroundColor: primaryBlue,
        elevation: 0,
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [lightBlue, Colors.white],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            const SizedBox(height: 20),

            // Header Section
            _buildHeader(),

            const SizedBox(height: 30),

            // Account Settings
            _buildSectionTitle("Compte"),
            _buildSettingTile(
              icon: Icons.person,
              title: "Profil",
              subtitle: "Modifier les informations de votre compte",
              onTap: () {},
            ),
            _buildSettingTile(
              icon: Icons.lock,
              title: "Sécurité",
              subtitle: "Changer votre mot de passe",
              onTap: () {},
            ),

            const SizedBox(height: 20),

            // App Settings
            _buildSectionTitle("Application"),
            _buildSettingTile(
              icon: Icons.notifications,
              title: "Notifications",
              subtitle: "Gérer vos alertes et rappels",
              onTap: () {},
            ),
            _buildSettingTile(
              icon: Icons.palette,
              title: "Thème",
              subtitle: "Changer les couleurs de l’application",
              onTap: () {},
            ),
            _buildSettingTile(
              icon: Icons.language,
              title: "Langue",
              subtitle: "Français",
              onTap: () {},
            ),

            const SizedBox(height: 20),

            // About Section
            _buildSectionTitle("À propos"),
            _buildSettingTile(
              icon: Icons.info,
              title: "Version",
              subtitle: "1.0.0",
              onTap: () {},
            ),
            _buildSettingTile(
              icon: Icons.help_outline,
              title: "Aide et Support",
              subtitle: "FAQ, assistance et contact",
              onTap: () {},
            ),

            const SizedBox(height: 30),

            // Logout Button
            ElevatedButton.icon(
              onPressed: () async {
                prefs = await SharedPreferences.getInstance();
                prefs.setBool('Connecte', false);
                Navigator.pushNamedAndRemoveUntil(
                    context, '/inscription', (route) => false);
              },
              icon: const Icon(Icons.logout),
              label: const Text(
                "Déconnexion",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: primaryBlue,
                padding:
                const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.9),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.blueAccent.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, 4),
          )
        ],
      ),
      padding: const EdgeInsets.all(20),
      child: Row(
        children: [
          CircleAvatar(
            radius: 35,
            backgroundColor: const Color(0xFFBBDEFB),
            child: const Icon(Icons.person, color: Colors.white, size: 40),
          ),
          const SizedBox(width: 20),
          const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Utilisateur",
                style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87),
              ),
              SizedBox(height: 4),
              Text(
                "voyageur@email.com",
                style: TextStyle(color: Colors.grey),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Text(
        title,
        style: const TextStyle(
          color: Color(0xFF1565C0),
          fontWeight: FontWeight.bold,
          fontSize: 16,
        ),
      ),
    );
  }

  Widget _buildSettingTile({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      elevation: 3,
      shadowColor: Colors.blue.withOpacity(0.2),
      margin: const EdgeInsets.symmetric(vertical: 6),
      child: ListTile(
        leading: Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(

            color: const Color(0xFF1976D2).withOpacity(0.1),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, color: const Color(0xFF1976D2)),
        ),
        title: Text(title,
            style: const TextStyle(
                fontWeight: FontWeight.w600, color: Colors.black87)),
        subtitle: Text(subtitle, style: const TextStyle(color: Colors.grey)),
        trailing:
        const Icon(Icons.arrow_forward_ios, color: Colors.grey, size: 18),
        onTap: onTap,
      ),
    );
  }
}
