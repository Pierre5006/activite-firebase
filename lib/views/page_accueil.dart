import 'package:flutter/material.dart';
import 'ajout_redacteur_page.dart';
import 'redacteur_info_page.dart';
import '../controllers/redacteur_controller.dart';
import '../widgets/section_titre.dart';
import '../widgets/section_text.dart';
import '../widgets/section_icone.dart';
import '../widgets/section_service.dart';

class PageAccueil extends StatelessWidget {
  final RedacteurController controller = RedacteurController();
  PageAccueil({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Magazine Infos'),
        actions: [
          IconButton(icon: const Icon(Icons.search), onPressed: () {}),
        ],
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.primary,
              ),
              child: Text(
                'Magazine Infos',
                style: TextStyle(color: Colors.white, fontSize: 24),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.person_add),
              title: const Text('Ajouter un Rédacteur'),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(context, MaterialPageRoute(
                  builder: (_) => AjoutRedacteurPage(controller: controller),
                ));
              },
            ),
            ListTile(
              leading: const Icon(Icons.group),
              title: const Text('Informations des Rédacteurs'),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(context, MaterialPageRoute(
                  builder: (_) => RedacteurInfoPage(controller: controller),
                ));
              },
            ),
          ],
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Image de couverture locale
            Image.asset(
              'assets/images/cover.jpg',
              height: 200,
              width: double.infinity,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => Container(
                height: 200,
                color: Colors.grey[200],
                child: const Center(child: Icon(Icons.image, size: 60, color: Colors.grey)),
              ),
            ),
            const SizedBox(height: 16),
            const SectionTitre(texte: 'Bienvenue au Magazine Infos'),
            const SectionText(texte: 'Votre magazine numérique, votre source d\'inspiration'),
            const SectionText(
              texte: 'Magazine Infos est bien plus qu\'un simple magazine d\'informations. '
                  'C\'est votre passerelle vers le monde, une source inestimable de connaissances '
                  'et d\'actualités soigneusement sélectionnées pour vous éclairer sur les enjeux '
                  'mondiaux, la culture, la science, la technologie et le divertissement.',
            ),
            const SizedBox(height: 16),
            // Icônes TEL / MAIL / PARTAGE
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  SectionIcone(icone: Icons.phone, label: 'TEL', onTap: () {}),
                  SectionIcone(icone: Icons.mail, label: 'MAIL', onTap: () {}),
                  SectionIcone(icone: Icons.share, label: 'PARTAGE', onTap: () {}),
                ],
              ),
            ),
            const SizedBox(height: 20),
            // Deux images de service locales
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  SectionService(imagePath: 'assets/images/service1.jpg', titre: 'Rédaction'),
                  const SizedBox(width: 12),
                  SectionService(imagePath: 'assets/images/service2.jpg', titre: 'Édition'),
                ],
              ),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}