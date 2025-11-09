import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

void main() {
  runApp(const KaliLinuxApp());
}

class KaliLinuxApp extends StatelessWidget {
  const KaliLinuxApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Kali Linux Courses',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF1A1A1A),
      ),
      home: const HomeScreen(),
      routes: {
        '/file_commands': (context) => const FileCommandsScreen(),
        '/g_process': (context) => const GProcessusScreen(),
        '/sys_info': (context) => const SysInfoScreen(),
        '/compress_network': (context) => const CoNetworkScreen(),
        '/propos': (context) => const AProposScreen(),
        '/nmap_co': (context) => const NmapCoScreen(),
        '/wifi_hack': (context) => const WifiHackScreen(),
        '/raccourcis': (context) => const RaccourcisTerminalScreen(),
        '/top_app': (context) => const TopAppScreen(),
        '/sys_files': (context) => const SysFileScreen(),
        '/env_bureau': (context) => const EnvBureauScreen(),
        '/metasploit_course': (context) => const MetasploitCourseScreen(),
        '/wireshark_course': (context) => const WiresharkCourseScreen(),
        '/try_hack_me_labs': (context) => const TryHackMeLabsScreen(),
        '/alt_commands': (context) => const AlterCommandsScreen(),
      },
    );
  }
}

// ============================ ACCUEIL ============================
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF1A1A1A),
        title: Row(
          children: [
            const Text(
              "KALI Course",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: Color(0xFFE1E5E7),
              ),
            ),
            const Spacer(),
            TextButton(
              onPressed: () {
                Navigator.pushNamed(context, '/propos');
              },
              child: const Text(
                "A Propos",
                style: TextStyle(color: Color(0xFFFF2FC7)),
              ),
            ),
          ],
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(10),
        child: Column(
          children: [
            _buildMenuButton(
              "Commandes Pour Fichier",
              () => Navigator.pushNamed(context, '/file_commands'),
            ),
            _buildMenuButton(
              "Gestion de Processus",
              () => Navigator.pushNamed(context, '/g_process'),
            ),
            _buildMenuButton(
              "Info Système",
              () => Navigator.pushNamed(context, '/sys_info'),
            ),
            _buildMenuButton(
              "Compression & Connection",
              () => Navigator.pushNamed(context, '/compress_network'),
            ),
            _buildMenuButton(
              "Nmap Commandes",
              () => Navigator.pushNamed(context, '/nmap_co'),
            ),
            _buildMenuButton(
              "Pirater Wifi",
              () => Navigator.pushNamed(context, '/wifi_hack'),
            ),
            _buildMenuButton(
              "Raccourcis Terminal",
              () => Navigator.pushNamed(context, '/raccourcis'),
            ),
            _buildMenuButton(
              "Top 10 Outils Kali Linux",
              () => Navigator.pushNamed(context, '/top_app'),
            ),
            _buildMenuButton(
              "Système de Fichiers",
              () => Navigator.pushNamed(context, '/sys_files'),
            ),
            _buildMenuButton(
              "Environnement de Bureau",
              () => Navigator.pushNamed(context, '/env_bureau'),
            ),
            _buildMenuButton(
              "Metasploit",
              () => Navigator.pushNamed(context, '/metasploit_course'),
            ),
            _buildMenuButton(
              "Wireshark",
              () => Navigator.pushNamed(context, '/wireshark_course'),
            ),
            _buildMenuButton(
              "Try Hack Me Labs",
              () => Navigator.pushNamed(context, '/try_hack_me_labs'),
            ),
            _buildMenuButton(
              "Commandes Modernes",
              () => Navigator.pushNamed(context, '/alt_commands'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMenuButton(String text, VoidCallback onPressed) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.symmetric(vertical: 5),
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.transparent,
          foregroundColor: const Color(0xFFFF2FC7),
          side: const BorderSide(color: Color(0xFFFF2FC7), width: 1),
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
          padding: const EdgeInsets.symmetric(vertical: 15),
        ),
        child: Text(text),
      ),
    );
  }
}

// ============================ COMMANDES MODERNES ============================
class AlterCommandsScreen extends StatelessWidget {
  const AlterCommandsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Commandes Modernes",
          style:
              TextStyle(color: Color(0xFFE1E5E7), fontWeight: FontWeight.bold),
        ),
        backgroundColor: const Color(0xFF1A1A1A),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(10),
        child: Column(
          children: [
            _buildInfoContainer(
                "Dans cette partie on va voir des alternatives au commandes Linux plus moderne et plus facile a utiliser surtout "
                "si on est nouveau avec Linux mais cela ne veut pas dire que vous devez pas connaitre les commandes par défauts "
                "de linux on va voir les alternatives moderne des commandes les plus connues de tous la syntaxe ressemblera a sa: "
                "'COMMANDES_DE_BASE ==> COMMANDES MODERNES' et nous allons parler des commandes modernes au lieu des celle par défaut"),
            _buildCommandContainer("1. ls ==> eza",
                "Cette commande moderne fait la meme chose que la commande de base 'ls'. Elle a preque les meme options que 'ls' taper 'eza --help' pour voir toutes ces options"),
            _buildCommandContainer("1. cat ==> bat",
                "Cette commande moderne fait la meme chose que la commande de base 'cat'. La commande'bat' affiche les informations du fichier ouvert et améliore la lisibilité en ajoutant la coloration syntaxique et affiche le nombre de ligne"),
            _buildCommandContainer("1. htop ==> btop",
                "Cette commande moderne fait la meme chose que la commande de base 'htop'. La commande 'btop' nous donne énormement d'information graphique sur l'usage materiel de votre machine"),
            _buildCommandContainer("1. df ==> duf",
                "Cette commande moderne fait la meme chose que la commande de base 'df'. La commande 'duf' nous donne énormement d'information graphique sur l'usage de nos disques pour en savoir plus sur cette commande veillez taper 'duf --help'"),
            _buildCommandContainer("1. du ==> dust",
                "Cette commande moderne fait la meme chose que la commande de base 'du'. La commande 'dust' nous liste tout les dossier disponible dans un répertoire spécifique en donne énormement d'information avec une répresentation sous forme d'arborescence et nous donne la taille qu'occupe chaque dossier\n\nUtilisation:\ndust /chemin ou /dossier"),
            _buildCommandContainer("1. find ==> fd",
                "Cette commande moderne fait la meme chose que la commande de base 'find'. La commande 'fd' nous permet de faire une recherche complete avec des coloration particulière suivant le type de fichier\n\nUtilisation:\nfd [text à rechercher] /dossier"),
            _buildCommandContainer("1. wget / curl ==> httpie",
                "Cette commande moderne fait la meme chose que la commande de base 'wget ou curl'. La commande 'httpie' nous permet de télécharger des fichier a partir des liens qu'on va lui donné. Il nous offre de belle affichage avec une belle barre de progression\n\nUtilisation:\nhttpie --download [lien_à_télécharger]"),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoContainer(String text) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        border: Border.all(color: const Color(0xFFFF2FC7), width: 2),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Text(text),
    );
  }

  Widget _buildCommandContainer(String title, String description) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        border: Border.all(color: const Color(0xFFFF2FC7), width: 2),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 20,
              color: Color(0xFFFF2FC7),
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 5),
          Text(description),
        ],
      ),
    );
  }
}

// ============================ COMPRESSION & RÉSEAU ============================
class CoNetworkScreen extends StatelessWidget {
  const CoNetworkScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Compression & Connection",
          style:
              TextStyle(color: Color(0xFFE1E5E7), fontWeight: FontWeight.bold),
        ),
        backgroundColor: const Color(0xFF1A1A1A),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(10),
        child: Column(
          children: [
            _buildCommandContainer("1. tar cf file.tar fichier",
                "Cette commande permet de compresser un fichier en .tar en spécifiant le nom du fichier à compresser"),
            _buildCommandContainer("2. tar xf file.tar",
                "Cette commande nous permet de décompresser un fichier .tar"),
            _buildCommandContainer("3. tar czf file.tar.gz file",
                "Cette commande permet de compresser un fichier en .tar.gz avec Gzip"),
            _buildCommandContainer("4. tar xzf file.tar.gz",
                "Cette commande décompresse un fichier .tar.gz avec Gzip"),
            _buildCommandContainer("5. gzip 'fichier'",
                "Cette commande compresse un fichier en .gz"),
            _buildCommandContainer("6. gzip -d fichier.gz",
                "Cette commande décompresse un fichier .gz"),
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 20),
              child: Text(
                "Network",
                style: TextStyle(
                  fontSize: 30,
                  color: Color(0xFFFF2FC7),
                  fontWeight: FontWeight.bold,
                  fontStyle: FontStyle.italic,
                ),
              ),
            ),
            _buildCommandContainer("1. ifconfig / ip a",
                "Affiche les informations sur les interfaces réseau"),
            _buildCommandContainer(
                "2. ping [IP]", "Teste la communication avec une adresse IP"),
            _buildCommandContainer("3. whois [domain]",
                "Affiche les informations WHOIS d'un domaine"),
            _buildCommandContainer("4. wget 'lien_a_télécharger'",
                "Télécharge un fichier depuis Internet via une URL"),
            _buildCommandContainer("5. telnet [IP]",
                "Permet de se connecter au système en utilisant le port telnet"),
            _buildCommandContainer("6. ssh user@host",
                "Permet de se connecter à l'hote en tant qu'utilisateur"),
            _buildCommandContainer(
                "7. ip address add [IP] dev [interface_réseau]",
                "Cette commande nous permet de definir une addresse IP"),
            _buildCommandContainer("8. ip addr show",
                "Cette commande nous permet d'afficher toutes les interfaces réseau et adresses IP(commande iproute, plus puissante que ifconfig)"),
            _buildCommandContainer("9. dig [domain]",
                "Affiche les informations DNS pour un domaine"),
            _buildCommandContainer("10. host [domain]",
                "Cette commande nous permet de rechercher l'adresse IP DNS pour le nom"),
            _buildCommandContainer("11. netstat -tupl",
                "Cette commande nous permet de lister tous les ports actifs en écoute"),
          ],
        ),
      ),
    );
  }

  Widget _buildCommandContainer(String title, String description) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        border: Border.all(color: const Color(0xFFFF2FC7), width: 2),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 20,
              color: Color(0xFFFF2FC7),
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 5),
          Text(description),
        ],
      ),
    );
  }
}

// ============================ ENVIRONNEMENT BUREAU ============================
class EnvBureauScreen extends StatelessWidget {
  const EnvBureauScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Environnement de Bureau",
          style:
              TextStyle(color: Color(0xFFE1E5E7), fontWeight: FontWeight.bold),
        ),
        backgroundColor: const Color(0xFF1A1A1A),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Qu'est-ce qu'un environnement de bureau sous Linux ?",
              style: TextStyle(
                fontSize: 22,
                color: Color(0xFFFF2FC7),
                fontWeight: FontWeight.bold,
                fontStyle: FontStyle.italic,
              ),
            ),
            const SizedBox(height: 10),
            _buildInfoContainer(
                "Un environnement de bureau est un ensemble de composants founissant des éléments d'interface graphique(GUI) comme des icones, barres d'outils, fonds d'écran et widgets. Grace à lui, vous pouvez utiliser Linux graphiquement avec souris et clavier comme sous Windows ou MacOS.\n\nIl existe plusieurs environnements déterminant l'apparence et l'interaction avec votre système.\n\nLa plupart incluent des applications intégrées pour une expérience uniforme: (explorateur de fichiers, recherche, menu d'applications, utilitaires pour fond d'écran, éditeurs de texte, etc.)\n\nSans environnement de bureau, vous seriez limité au terminal et aux commandes"),
            _buildInfoContainer(
                "Top 5 des environnements Linux\n\n1 KDE\n2 GNOME\n3 XFCE\n4 MATE\n5 CINNAMON"),
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 10),
              child: Text(
                "KDE",
                style: TextStyle(
                  fontSize: 18,
                  color: Color(0xFFFF2FC7),
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
            ),
            _buildInfoContainer(
                "KDE est un environnement de bureau pour Linux on le retrouve sur plusieurs distrubtions Linux notament avec (Arch Linux, Kali LInux etc). Il est utilisé par des millions d'utilisateurs, il dispose de plusieurs applications pour la communication, travail, édutions et pleins d'autres.\n\nKDE est Open Source ce qui veut dire nimporte qui peut l'installer gratuitement et chacun peut le modifier en fonction de ces besoins son code source est disponible sur Internet"),
            _buildInfoContainer(
                "Avantages:\n\n1 Interface moderne et soignée\n2 Hautement personnalisable\n3 Outils intégrés utiles\n4 Très léger\n\nInconvenients:\n\n1 Les options de personnalisation peuvent dérouter les débutants"),
            _buildCodeContainer(
                "Installation de KDE:\n\nsudo apt update && sudo apt upgrade\n\nsudo apt install kali-desktop-kde -y\n\nsudo update-alternatives --config x-session-manager\n\nsudo apt purge --autoremove kali-desktop-xfce"),
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 10),
              child: Text(
                "MATE",
                style: TextStyle(
                  fontSize: 18,
                  color: Color(0xFFFF2FC7),
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
            ),
            _buildInfoContainer(
                "MATE est un environnement de bureau libre fonctionnant sous Linux et BSD\n\nSon nom vient de la plante sud-américaine yerba mate. A l'origine en majuscules comme KDE/LXDE, il a adopté l'acronyme récursive MATE(Advanced Traditional Environment). Ce nouveau nom évite les conflits avec GNOME 3.\n\nMATE supporte GTK3 et est soutenu par le développeur d'Ubuntu MATE Martin Wimpress et l'équipe de Linux Mint\n\nNous considérons MATE comme un environnement à part entière, comme KDE ou GNOME. Popularisé par GNOME 2."),
            _buildInfoContainer(
                "Avantages:\n\n1 Simple d'utilisation et robuste\n2 Léger\n3 Personnalisable\n\nInconvenients:\n\n1 Expérience utilisateur pas toujours intuitive"),
            _buildCodeContainer(
                "Installation de MATE:\n\nsudo apt update && sudo apt upgrade\n\nsudo apt install mate-desktop-environment\n\nsudo update-alternatives --config x-session-manager\n\nsudo reboot"),
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 10),
              child: Text(
                "GNOME",
                style: TextStyle(
                  fontSize: 18,
                  color: Color(0xFFFF2FC7),
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
            ),
            _buildInfoContainer(
                "GNOME est un environnement de bureau libre pour systèmes Unix. Développé par des bénévoles et contributeurs dont (Red Hat), c'est un projet international créant des frameworks logiciels et applications, avec un accent sur l'accessibilité et l'internationalisation\n\nGNOME est l'environnement par défaut de plusieurs distributions majeures notament (Fedora, Debian, Ubuntu, etc). Le fork de GNOME, MATE, est privilégié pour les systèmes au ressources limitées"),
            _buildInfoContainer(
                "Avantages:\n\n1 Interface moderne adaptée au tactile\n2 Extensible via extensions GNOME Shell\n3 Personnalisable\n\nInconvenients:\n\n1 Inadapté au vieux ordinateurs\n2 Interface peu familière pour les utilisateurs de Windows"),
            _buildCodeContainer(
                "Installation de GNOME:\n\nsudo apt update && sudo apt upgrade\n\nsudo apt install kali-desktop-gnome -y\n\nsudo update-alternatives --config x-session-manager\n\nsudo apt purge --autoremove kali-desktop-xfce"),
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 10),
              child: Text(
                "CINNAMON",
                style: TextStyle(
                  fontSize: 18,
                  color: Color(0xFFFF2FC7),
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
            ),
            _buildInfoContainer(
                "Cinnamon est un environnement libre dérivé de GNOME mais suivant les conventions des bureaux traditionnels. Principal environnement de Linux Mint, il est disponible pour distributions Linux/Unix.\n\nJoli et personnalisable, Cinnamon supporte de nombreux logiciels GNOME et est disponible sous Ubuntu, Debian, OpenSUSE, Arch Linux et Fedora"),
            _buildInfoContainer(
                "Avantages:\n\n1 Design élégant\n2 Interface familière\n3 Personnalisable\n\nInconvenients:\n\n1 Expérience utilisateur pas toujours intuitive"),
            _buildCodeContainer(
                "Installation de CINNAMON:\n\nsudo apt update && sudo apt upgrade\n\nsudo apt install cinnamon -y\n\nsudo reboot"),
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 10),
              child: Text(
                "XFCE",
                style: TextStyle(
                  fontSize: 18,
                  color: Color(0xFFFF2FC7),
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
            ),
            _buildInfoContainer(
                "XFCE est un environnement léger pour systèmes Linux, il est rapide, faible de consommation de ressources et interface attrayante\n\nSuivant la philosophie Linux de modularité, XFCE se comporse d'éléments packagés séparément. Il respecte les standards freedesktop.org.\n\nXFCE est disponible sur Linux, BSD, Solaris, Cygwin et MacOS, sur l'architecture x86, PPC, Spack..."),
            _buildInfoContainer(
                "Avantages:\n\n1 Léger et adapté au vieux PC\n2 Moderne et visuel\n3 Interface familière type Windows\n\nInconvenients:\n\n1 Personnalisations avancées limitées"),
            _buildCodeContainer(
                "Installation de XFCE:\n\nsudo apt update && sudo apt upgrade\n\nsudo apt install kali-desktop-xfce -y\n\nsudo update-alternatives --config x-session-manager\n\nsudo reboot"),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoContainer(String text) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        border: Border.all(color: const Color(0xFFFF2FC7), width: 2),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Text(text),
    );
  }

  Widget _buildCodeContainer(String code) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.black,
        border: Border.all(color: const Color(0xFFFF2FC7), width: 2),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Installation:",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 5),
          SelectableText(
            code,
            style: const TextStyle(color: Color(0xFF0f8415), fontSize: 15),
          ),
        ],
      ),
    );
  }
}

// ============================ COMMANDES FICHIER ============================
class FileCommandsScreen extends StatelessWidget {
  const FileCommandsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Commandes Fichier",
          style:
              TextStyle(color: Color(0xFFE1E5E7), fontWeight: FontWeight.bold),
        ),
        backgroundColor: const Color(0xFF1A1A1A),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(10),
        child: Column(
          children: [
            _buildCommandContainer("1. ls",
                "Cette commande nous permet de lister tous les fichiers et dossiers dans le répertoire actuel"),
            _buildCommandContainer("2. ls -la",
                "Liste le répertoire actuel en une liste formatée et en affichant les fichiers cachés"),
            _buildCommandContainer("3. ls -lt",
                "Liste le répertoire actuel en triant la liste formatée en fonction des modifications récentes"),
            _buildCommandContainer("4. cd 'chemin'",
                "Cette commande nous permet de naviguer du répertoire actuel vers un répertoire ou dossier cible"),
            _buildCommandContainer("5. cd ..",
                "Cette commande nous permet de faire un pas en arrière en quittant de notre répertoire actuel"),
            _buildCommandContainer("6. pwd",
                "Cette commande nous permet de voir dans quel répertoire nous nous trouvions"),
            _buildCommandContainer("7. mkdir",
                "Cette commande nous permet de créer un dossier / répertoire dans le répertoire actuel"),
            _buildCommandContainer("8. cat 'nom_du_fichier'",
                "Cette commande nous permet de voir le contenu d'un fichier directement dans le terminal mais il est dès fois limité"),
            _buildCommandContainer("9. more 'nom_du_fichier'",
                "Cette commande est comme cat mais avec cett commande on a plus de détail sur le fichier ouvert"),
            _buildCommandContainer("10. head 'nom_du_fichier'",
                "Cette commande est comme cat mais elle nous montre seulement le header du fichier"),
            _buildCommandContainer("11. touch 'nom_du_fichier'",
                "Cette commande nous permet de créer un fichier directement dans le répertoire actuel"),
            _buildCommandContainer("12. rm 'nom_du_fichier'",
                "Cette commande nous permet de supprimer le nom / chemin du fihcier indiquer.\nAvec l'option '-r' suivie du nom / chemin d'un dossier il le supprime.\nAvec l'option '-f ' il force la suppression d'un fichier spécificié"),
            _buildCommandContainer("13. cp 'chemin_destination'",
                "Cette commande nous permet de copier un fichier vers chemin specifique"),
          ],
        ),
      ),
    );
  }

  Widget _buildCommandContainer(String title, String description) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        border: Border.all(color: const Color(0xFFFF2FC7), width: 2),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 20,
              color: Color(0xFFFF2FC7),
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 5),
          Text(description),
        ],
      ),
    );
  }
}

// ============================ GESTION PROCESSUS ============================
class GProcessusScreen extends StatelessWidget {
  const GProcessusScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Gestion de Processus",
          style:
              TextStyle(color: Color(0xFFE1E5E7), fontWeight: FontWeight.bold),
        ),
        backgroundColor: const Color(0xFF1A1A1A),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(10),
        child: Column(
          children: [
            _buildCommandContainer("1. ps",
                "Cette commande nous permet d'afficher les processus en cours d'éxecution récemment"),
            _buildCommandContainer("2. top",
                "Cette commande nous permet d'afficher tous les processus en cours d'éxecution"),
            _buildCommandContainer("3. kill pid",
                "Cette commande nous permet de tuer un processus en cours d'éxecution en spécifiant son PID"),
            _buildCommandContainer("4. bg",
                "Cette commande nous permet de lister les taches arretées ou en arrière-plan"),
            _buildCommandContainer("5. fg",
                "Cette commande nous permet d'afficher le processus le plus récent au premier plan"),
            _buildCommandContainer("6. pkill 'modèle'",
                "Cette commande nous permet de tuer tous les processus correspondant au modèle"),
            _buildCommandContainer("7. locate 'chemin_fichier'",
                "Cette commande nous permet de voir tous les instances d'un fichier dans tous les répertoire du système"),
            _buildCommandContainer("8. chmod +x 'file / directory'",
                "Cette commande nous permet de donner les droits de root a un fichier ou un dossier spécifique"),
          ],
        ),
      ),
    );
  }

  Widget _buildCommandContainer(String title, String description) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        border: Border.all(color: const Color(0xFFFF2FC7), width: 2),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 20,
              color: Color(0xFFFF2FC7),
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 5),
          Text(description),
        ],
      ),
    );
  }
}

// ============================ METASPLOIT ============================
class MetasploitCourseScreen extends StatelessWidget {
  const MetasploitCourseScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Metasploit",
          style:
              TextStyle(color: Color(0xFFE1E5E7), fontWeight: FontWeight.bold),
        ),
        backgroundColor: const Color(0xFF1A1A1A),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildInfoContainer(
                "Metasploit est un projet concerné par la sécurité de l'information, car il comprend de nombreuses vulnérabilités de sécurité pour les tests de pénétration des téléphones, des systèmes Windowsn MacOS et autres. De nombreux débutants commencent avec ce projet au début de leur parcours d'apprentissage de la sécurité de l'information, et meme les professionnels ne peuvent pas se passer de ce projet\n\nCe projet est préinstallé avec le système Kali Linux, et il convient de noter que le projet a deux version, une gratuite et l'autre payante, mais il n'y a pas de différences majeures, mais maintenant nous allons utiliser la version préinstallée avec le Kali Linux système\n\nCommençons par les commandes importants du projet"),

            const Padding(
              padding: EdgeInsets.symmetric(vertical: 10),
              child: Text(
                "msfconsole",
                style: TextStyle(
                  fontSize: 18,
                  color: Color(0xFFFF2FC7),
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
            ),
            _buildInfoContainer(
                "Pour exécuter le système depuis le terminal ou vous pouvez l'exécuter en appuyant sur l'icone du dragon en haut a gauche de l'écran puis en allant dans menu 'Exploitation Tools' puis 'Metasploit Framework'"),

            // Image pour msfconsole
            _buildImageContainer("assets/images/metasploit/msfconsole.png",
                "Interface msfconsole"),

            const Padding(
              padding: EdgeInsets.symmetric(vertical: 10),
              child: Text(
                "msfupdate",
                style: TextStyle(
                  fontSize: 18,
                  color: Color(0xFFFF2FC7),
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
            ),
            _buildInfoContainer(
                "Pour mettre à jour Metasploit, comme dans chaque nouvelle version de nouvelles failles de sécurité sont ajustées au projet\n\nVous remarquerez dans l'image ci-dessous le numero de version de version(6.0.30) et sous la version le nombre et les types de vulnérabilités qui existent que vous pouvez utiliser dans le projet, il convient de noter que des vulnérabilités different par leurs types, où l'exploition des 'auxiliary' diffère de l'exploitation des 'payloads'"),

            // Image pour msfupdate
            _buildImageContainer("assets/images/metasploit/meta2.jpg",
                "Mise à jour de Metasploit"),

            const Padding(
              padding: EdgeInsets.symmetric(vertical: 10),
              child: Text(
                "help",
                style: TextStyle(
                  fontSize: 18,
                  color: Color(0xFFFF2FC7),
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
            ),
            _buildInfoContainer(
                "Connaitre quelques commandes qui vous aideront à utiliser le projet"),

            // Image pour help
            _buildImageContainer(
                "assets/images/metasploit/meta3.jpg", "Commande help"),

            const Padding(
              padding: EdgeInsets.symmetric(vertical: 10),
              child: Text(
                "search",
                style: TextStyle(
                  fontSize: 18,
                  color: Color(0xFFFF2FC7),
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
            ),
            _buildInfoContainer(
                "Cette commande sert à faciliter la recherche afin que vous ne tapiez qu'un mot et qu'elle recherche ce mot dans les failles de sécurité du projet\n\nExemples:\n'search' Android\n\nIl va maintenant rechercher les failles de sécurité dans les systèmes Android.\n\nVous pouvez également rechercher la vulnérabilité avec le type d'exploit pour faciliter la sélection\n\nExemples:\n'search' Android 'type:'exploit\n\nNous avons maintenant identifié le système, avec le type d'exploitation"),

            // Image pour search
            _buildImageContainer(
                "assets/images/metasploit/meta4.jpg", "Commande search"),

            const Padding(
              padding: EdgeInsets.symmetric(vertical: 10),
              child: Text(
                "use",
                style: TextStyle(
                  fontSize: 18,
                  color: Color(0xFFFF2FC7),
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
            ),
            _buildInfoContainer(
                "Maintenant les types de vulnérabilités qui existent sont apparus, pour les utiliser, tapez le mot 'use' puis le numéro correspondant à la vulnérabilité\n\nExemples:\n'use' 39"),

            // Image pour use
            _buildImageContainer(
                "assets/images/metasploit/meta5.jpg", "Commande use"),

            _buildInfoContainer(
                "Ou écrivez le nom de la vulnérabilité que vous souhaitez utilisée\n\nExemples:\n'use' exemple\n\nA la place du mot 'exemple', mettez le nom de la vulnérabilité que vous souhaitez utiliser. Nous somme maintenant comme vous le remarquez à l'interieur de cette vulnérabilité"),

            const Padding(
              padding: EdgeInsets.symmetric(vertical: 10),
              child: Text(
                "info",
                style: TextStyle(
                  fontSize: 18,
                  color: Color(0xFFFF2FC7),
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
            ),
            _buildInfoContainer(
                "Pour trouver des informations sur le développeur et le travail de l'outil...etc"),

            // Image pour info
            _buildImageContainer(
                "assets/images/metasploit/meta6.jpg", "Commande info"),

            const Padding(
              padding: EdgeInsets.symmetric(vertical: 10),
              child: Text(
                "options",
                style: TextStyle(
                  fontSize: 18,
                  color: Color(0xFFFF2FC7),
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
            ),
            _buildInfoContainer(
                "Connaitre les exigences des travaux d'exploitation"),

            // Image pour options
            _buildImageContainer(
                "assets/images/metasploit/meta7.jpg", "Commande options"),

            const Padding(
              padding: EdgeInsets.symmetric(vertical: 10),
              child: Text(
                "exit",
                style: TextStyle(
                  fontSize: 18,
                  color: Color(0xFFFF2FC7),
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
            ),
            _buildInfoContainer(
                "Cette commande nous permet de quitter l'outil Metasploit"),

            // Section supplémentaire avec plus d'images
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 10),
              child: Text(
                "Interface Graphique",
                style: TextStyle(
                  fontSize: 18,
                  color: Color(0xFFFF2FC7),
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
            ),
            _buildInfoContainer(
                "Metasploit dispose également d'une interface graphique appelée Armitage qui facilite son utilisation pour les débutants."),

            // Image pour l'interface graphique
            _buildImageContainer(
                "assets/images/metasploit/meta8.jpg", "Interface Armitage"),

            const Padding(
              padding: EdgeInsets.symmetric(vertical: 10),
              child: Text(
                "Génération de Payload",
                style: TextStyle(
                  fontSize: 18,
                  color: Color(0xFFFF2FC7),
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
            ),
            _buildInfoContainer(
                "Utilisation de msfvenom pour générer des payloads personnalisés pour différentes plateformes."),

            // Image pour msfvenom
            _buildImageContainer("assets/images/metasploit/meta9.jpg",
                "Génération de payload avec msfvenom"),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoContainer(String text) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        border: Border.all(color: const Color(0xFFFF2FC7), width: 2),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Text(text),
    );
  }

  Widget _buildImageContainer(String imagePath, String description) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 15),
      child: Column(
        children: [
          Container(
            decoration: BoxDecoration(
              border: Border.all(color: const Color(0xFFFF2FC7), width: 2),
              borderRadius: BorderRadius.circular(10),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.asset(
                imagePath,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    height: 200,
                    color: Colors.grey[800],
                    child: const Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.image_not_supported,
                            size: 50, color: Colors.grey),
                        SizedBox(height: 10),
                        Text(
                          'Image non trouvée',
                          style: TextStyle(color: Colors.grey),
                        ),
                        Text(
                          'Placez vos images dans assets/images/metasploit/',
                          style: TextStyle(color: Colors.grey, fontSize: 12),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ),
          const SizedBox(height: 5),
          Text(
            description,
            style: const TextStyle(
              fontSize: 14,
              color: Colors.grey,
              fontStyle: FontStyle.italic,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

// ============================ NMAP ============================
class NmapCoScreen extends StatelessWidget {
  const NmapCoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Nmap Commandes",
          style:
              TextStyle(color: Color(0xFFE1E5E7), fontWeight: FontWeight.bold),
        ),
        backgroundColor: const Color(0xFF1A1A1A),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(10),
        child: Column(
          children: [
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 20),
              child: Text(
                "Commandes De Base",
                style: TextStyle(
                  fontSize: 30,
                  color: Color(0xFFFF2FC7),
                  fontWeight: FontWeight.bold,
                  fontStyle: FontStyle.italic,
                ),
              ),
            ),
            _buildCommandContainer("1. nmap [IP]",
                "Verifie les ports TCP ouverts sur la cible, nous donnant un instantané des points d'entrée du réseau"),
            _buildCommandContainer("2. nmap -SU [IP]",
                "Analyse des ports UDP ouverts, qui sont généralement associés à certaines vulnérabilités"),
            _buildCommandContainer("3. nmap -O [IP]",
                "Cette commande nous permet d'identifier le système d'exploitation exécutée sur la machine cible"),
            _buildCommandContainer("4. nmap -sV [IP]",
                "Nous aide à déterminer les version spécifiques des services exécutés sur les ports ouverts"),
            _buildCommandContainer("5. nmap -A [IP]",
                "Effectue une analyse complète qui comprend la détection du système d'exploitation, la détection de version, l'analyse des scripts et le traceroute"),
            _buildCommandContainer("6. nmap -sn [IP]/24",
                "Verifie les appareils d'une plage IP spécifiée sont en ligne sans analyser les ports ouverts"),
            _buildCommandContainer("7. nmap -p plage_port [IP]",
                "Permet d'analyser uniquement une plage spécifique de ports sur le système cible"),
            _buildCommandContainer("8. nmap -sC [IP]",
                "Exécute les scripts Nmap par défaut pour les controles de sécurité courants, utiles pour les évaluations rapides des vulnérabilités"),
            _buildCommandContainer("9. nmap --script vuln [IP]",
                "Utilise des scripts pour trouver des vulnérabilités potentielles sur le système cible"),
            _buildCommandContainer("10. nmap -F [IP]",
                "Une analyse plus rapide qui vérifie moins de ports, souvent utilisée dans les grands réseaux"),
            _buildCommandContainer("11. nmap --traceroute [IP]",
                "Identifie le chemin emprunté par les paquets depuis notre appareil jusqu'à la cible"),
            _buildCommandContainer("12. nmap -sA [IP]",
                "Permet de détecter les pare-feu en analysant les ports ouverts et fermés"),
            _buildCommandContainer("13. nmap -sO [IP]",
                "Permet de verifier les protocoles IP pris en charge sur la cible"),
            _buildCommandContainer("14. nmap -PS [IP]",
                "Envoie des paquets SYN pour voir si les hotes sont en ligne sans établir une connexion complète"),
            _buildCommandContainer("15. nmap -sI [zombie_IP] [IP]",
                "Utilise un hote <zombie> pour effectuer une analyse furtive, masquant notre adresse IP à la cible"),
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 20),
              child: Text(
                "Commandes Avancées",
                style: TextStyle(
                  fontSize: 30,
                  color: Color(0xFFFF2FC7),
                  fontWeight: FontWeight.bold,
                  fontStyle: FontStyle.italic,
                ),
              ),
            ),
            _buildCommandContainer("1. nmap -A -T4 [IP]",
                "Augmente la vitesse d'analyse grace à une détection agressive du système d'exploitation et des services, utile dans les scénarios sensible au temps"),
            _buildCommandContainer("2. nmap -sU -p 53, 67, 161 [IP]",
                "Analyse des ports UDP spécifique tels que DNS, DHCP et SNMP"),
            _buildCommandContainer("3. nmap -p 1000 [IP]",
                "Cible les 1000 ports les plus couramment utilisés, nous offrant une vue plus large des services ouverts"),
            _buildCommandContainer("4. nmap --script ssl-heartbleed [IP]",
                "Verifie la vulnérabilité Heartbleed dans SSL/TLS, cruciale pour les sites contenant des données sensibles"),
            _buildCommandContainer("5. nmap --script default [IP]",
                "Exécute les scripts par défaut, une commande utile pour démarrer les évaluation de vulnérabilité"),
            _buildCommandContainer("6. nmap --script=script_name.nse [IP]",
                "Exécute des scripts personnalisés spécifique à partir du moteur de script Nmap"),
            _buildCommandContainer(
                "7. nmap --script script_name.nse --script-args arg=value [IP]",
                "Fournit des arguments à des scripts spécifiques, nous permettant de personnaliser l'analyse"),
            _buildCommandContainer("8. nmap -oX output_file.xml [IP_range]",
                "Enregistre les résultats de l'analyse dans un fichier XML pour une analyse plus facile"),
            _buildCommandContainer("9. nmap -iL [target_file.txt]",
                "Charge les adresses IP cibles à partir d'un fichier, efficace pour ananlyser de grands réseaux"),
            _buildCommandContainer("10. nmap --script http-vuln* [IP]",
                "Utilise des scripts pour les vulnérabilités courantes liées à HTTP, vitales pour la sécurité du serveur Web"),
          ],
        ),
      ),
    );
  }

  Widget _buildCommandContainer(String title, String description) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        border: Border.all(color: const Color(0xFFFF2FC7), width: 2),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 20,
              color: Color(0xFFFF2FC7),
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 5),
          Text(description),
        ],
      ),
    );
  }
}

// ============================ A PROPOS ============================
class AProposScreen extends StatelessWidget {
  const AProposScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          "A Propos",
          style:
              TextStyle(color: Color(0xFFE1E5E7), fontWeight: FontWeight.bold),
        ),
        backgroundColor: const Color(0xFF1A1A1A),
        actions: const [
          Row(
            children: [
              Text(
                "Plan",
                style: TextStyle(
                    fontSize: 20,
                    color: Color(0xFFFF2FC7),
                    fontWeight: FontWeight.bold),
              ),
              VerticalDivider(color: Color(0xFFFF2FC7), width: 20),
              Text("Premium", style: TextStyle(fontSize: 15)),
              SizedBox(width: 6),
            ],
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(15),
        child: Container(
          padding: const EdgeInsets.all(15),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(15),
            border: Border.all(color: const Color(0xFFFF2FC7), width: 2),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "🐧 Apprends Linux comme un pro — découvre Kali Linux et ses outils puissants !\n\n"
                "Bienvenue dans mon application ! 🎓  \n"
                "Je l'ai créée pour toutes celles et ceux qui veulent apprendre, comprendre et maîtriser le monde fascinant des distributions Linux, avec une attention particulière portée à Kali Linux — la référence incontournable pour la cybersécurité, le pentesting et le hacking éthique.  \n\n"
                "Ici, tu n'apprendras pas seulement à taper des commandes, mais à comprendre réellement comment fonctionne Linux.  \n"
                "Pas à pas, l'application te guide depuis les bases jusqu'aux aspects les plus avancés, pour que tu deviennes à ton tour un véritable utilisateur Linux autonome, curieux et compétent.  \n\n"
                "🌍 Ce que tu vas découvrir :\n"
                "• Les fondamentaux des distributions Linux (Ubuntu, Debian, Fedora, etc.)\n"
                "• Les commandes indispensables pour gérer ton système comme un pro  \n"
                "• Les secrets du terminal et de la ligne de commande  \n"
                "• Une plongée complète dans Kali Linux et son univers unique  \n"
                "• La maîtrise des outils incontournables : Nmap, Metasploit, Burp Suite, Wireshark, Aircrack-ng, John the Ripper, et bien d'autres !  \n\n"
                "🔥 Ce que l'application t'apporte :\n"
                "• Une méthode simple et claire, accessible à tous  \n"
                "• Des explications détaillées, des exemples concrets et des exercices pratiques  \n"
                "• Un apprentissage progressif, à ton rythme  \n"
                "• Des mises à jour régulières pour découvrir toujours plus d'outils et de techniques  \n\n"
                "Que tu sois débutant, étudiant en cybersécurité ou passionné par le hacking éthique, cette application est ton meilleur compagnon pour apprendre, pratiquer et évoluer dans l'univers Linux.  \n"
                "Tu apprendras à manipuler Kali Linux comme un expert et à comprendre la logique qui fait la force du monde open source.  \n\n"
                "Rejoins dès maintenant la communauté des utilisateurs Linux et découvre le pouvoir de Kali Linux.  \n"
                "Installe l'application, explore, pratique et deviens un véritable maître du terminal ! 💻⚡\n\n"
                "Pour débloquer tous les cours veillez devenir un utilisateur pro en vous abonnant a la version premium de l'application",
                style: TextStyle(fontSize: 16),
              ),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text("Créateur : ",
                      style:
                          TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                  Text("Abdoul Goudousse Diallo",
                      style: TextStyle(fontSize: 16, color: Colors.blue[700])),
                ],
              ),
              const SizedBox(height: 10),
              const Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text("Mon Email : ",
                      style:
                          TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                  Expanded(
                    child: Text(
                      "abdoulgoudoussediallo25@gmail.com",
                      style: TextStyle(fontSize: 16, color: Colors.blue),
                      textAlign: TextAlign.end,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              const Text("Mes réseaux sociaux",
                  style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.cyan)),
              const SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  SizedBox(width: 10.0),
                  IconButton(
                    icon: const Icon(Icons.chat, color: Colors.white),
                    style: IconButton.styleFrom(
                      backgroundColor: const Color(0xFF25d360),
                      padding: const EdgeInsets.all(20),
                    ),
                    onPressed: () => _launchUrl("https://wa.me/624038605"),
                  ),
                  Expanded(
                    child: ElevatedButton.icon(
                      icon: const Icon(Icons.send, color: Colors.white),
                      label: const Text("Telegram",
                          style: TextStyle(color: Colors.white)),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF0088cc),
                        padding: const EdgeInsets.symmetric(vertical: 22),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(15)),
                      ),
                      onPressed: () => _launchUrl("https://t.me/Anoroot"),
                    ),
                  ),
                  const SizedBox(width: 10),
                  IconButton(
                    icon: const Icon(Icons.chat_bubble, color: Colors.white),
                    style: IconButton.styleFrom(
                      backgroundColor: const Color(0xFF0084FF),
                      padding: const EdgeInsets.all(20),
                    ),
                    onPressed: () => _launchUrl("https://m.me/Anonymous"),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _launchUrl(String url) async {
    final Uri uri = Uri.parse(url);
    if (!await launchUrl(uri)) {
      throw Exception('Could not launch $url');
    }
  }
}

// ============================ RACCOURCIS TERMINAL ============================
class RaccourcisTerminalScreen extends StatelessWidget {
  const RaccourcisTerminalScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Raccourcis Terminal",
          style:
              TextStyle(color: Color(0xFFE1E5E7), fontWeight: FontWeight.bold),
        ),
        backgroundColor: const Color(0xFF1A1A1A),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(10),
        child: Column(
          children: [
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 20),
              child: Text(
                "Navigation et Édition",
                style: TextStyle(
                  fontSize: 23,
                  color: Color(0xFFFF2FC7),
                  fontWeight: FontWeight.bold,
                  fontStyle: FontStyle.italic,
                ),
              ),
            ),
            _buildCommandContainer("1. Ctrl + A",
                "Ce raccourci déplace le curseur au début de la ligne actuelle."),
            _buildCommandContainer("2. Ctrl + E",
                "Ce raccourci déplace le curseur à la fin de la ligne actuelle."),
            _buildCommandContainer("3. Ctrl + U",
                "Ce raccourci coupe tout le texte avant le curseur dans la ligne."),
            _buildCommandContainer("4. Ctrl + K",
                "Ce raccourci coupe tout le texte après le curseur dans la ligne."),
            _buildCommandContainer("5. Ctrl + W",
                "Ce raccourci coupe le mot situé avant le curseur."),
            _buildCommandContainer("6. Ctrl + Y",
                "Ce raccourci colle le texte précédemment coupé avec Ctrl+U, Ctrl+K ou Ctrl+W."),
            _buildCommandContainer("7. Ctrl + L",
                "Ce raccourci nettoie l'écran du terminal, équivalent à la commande 'clear'."),
            _buildCommandContainer("8. Ctrl + C",
                "Ce raccourci interrompt la commande ou le processus en cours d'exécution."),
            _buildCommandContainer("9. Ctrl + D",
                "Ce raccourci met fin à la session du terminal ou ferme le shell."),
            _buildCommandContainer("10. Ctrl + Z",
                "Ce raccourci suspend le processus actuel et le place en arrière-plan."),
            _buildCommandContainer("11. Ctrl + _",
                "Ce raccourci annule la dernière modification effectuée (Undo) dans certaines consoles."),
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 20),
              child: Text(
                "Copier / Coller / Sélection",
                style: TextStyle(
                  fontSize: 23,
                  color: Color(0xFFFF2FC7),
                  fontWeight: FontWeight.bold,
                  fontStyle: FontStyle.italic,
                ),
              ),
            ),
            _buildCommandContainer("1. Ctrl + Shift + C",
                "Ce raccourci copie le texte sélectionné dans le terminal."),
            _buildCommandContainer("2. Ctrl + Shift + V",
                "Ce raccourci colle le texte depuis le presse-papiers dans le terminal."),
            _buildCommandContainer("3. Shift + Insert",
                "Ce raccourci colle également le texte, alternative à Ctrl + Shift + V."),
            _buildCommandContainer("4. Ctrl + Insert",
                "Ce raccourci copie le texte sélectionné, alternative à Ctrl + Shift + C."),
            _buildCommandContainer("5. Shift + Flèches",
                "Ce raccourci permet de sélectionner du texte avec le clavier."),
          ],
        ),
      ),
    );
  }

  Widget _buildCommandContainer(String title, String description) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        border: Border.all(color: const Color(0xFFFF2FC7), width: 2),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 20,
              color: Color(0xFFFF2FC7),
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 5),
          Text(description),
        ],
      ),
    );
  }
}

// ============================ SYSTÈME FICHIERS ============================
class SysFileScreen extends StatelessWidget {
  const SysFileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Système de Fichiers",
          style:
              TextStyle(color: Color(0xFFE1E5E7), fontWeight: FontWeight.bold),
        ),
        backgroundColor: const Color(0xFF1A1A1A),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(10),
        child: Column(
          children: [
            _buildCommandContainer("1. /",
                "Le répertoire racine, contenant tous les autres répertoires et fichiers système"),
            _buildCommandContainer("2. /bin",
                "Ce répertoire contient les binaires essentiels et commandes nécessaires au fonctionnement du système"),
            _buildCommandContainer("3. /boot",
                "Ce répertoire contient les fichier nécessaires au démarrage, comme le bootloader et le noyau"),
            _buildCommandContainer("4. /dev",
                "Ce répertoire contient les fichiers de périphériques répresentant le materiel du système"),
            _buildCommandContainer("5. /etc",
                "Ce répertoire contient les fichiers de configuration système, comme la configuration du réseau et les comptes utilisateurs"),
            _buildCommandContainer("6. /home",
                "Ce répertoire contient les répertoires personnels des comptes utilisateurs"),
            _buildCommandContainer("7. /lib",
                "Ce répertoire contient les bibliothèques système nécessaires au fonctionnement"),
            _buildCommandContainer("8. /mnt",
                "Ce répertoire est le point de montage pour systèmes de fichiers temporaires comme les disques externes"),
            _buildCommandContainer("9. /opt",
                "Ce répertoire contient les logiciels supplémentaires installés sur le système"),
            _buildCommandContainer("10. /proc",
                "Ce répertoire est le système de fichiers virtuel fournissant des informations sur le processus en cours et la configuration système"),
            _buildCommandContainer("11. /root",
                "C'est le répertoire personnel de l'utilisateur root"),
            _buildCommandContainer("12. /run",
                "Ce répertoire contient les fichiers créés par le système au démarrage, comme les fichiers PID"),
            _buildCommandContainer("13. /sbin",
                "Ce répertoire contient les binaires système pour l'administration"),
            _buildCommandContainer("14. /sys",
                "C'est le répertoire du système de fichiers virtuel fournissant des informations sur le matériel et la configuration"),
            _buildCommandContainer("15. /tmp",
                "Ce répertoire contient les fichiers temporaires créés par le système et les utilisateurs"),
            _buildCommandContainer("16. /usr",
                "Ce répertoire contient les binaires utilisateur, bibliothèques, documentation et autres fichiers"),
            _buildCommandContainer("17. /var",
                "Ce répertoire contient les fichiers variables comme les logs, emails et fichiers temporaires utilisés par le système"),
          ],
        ),
      ),
    );
  }

  Widget _buildCommandContainer(String title, String description) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        border: Border.all(color: const Color(0xFFFF2FC7), width: 2),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 24,
              color: Color(0xFFFF2FC7),
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 5),
          Text(description),
        ],
      ),
    );
  }
}

// ============================ INFOS SYSTÈME ============================
class SysInfoScreen extends StatelessWidget {
  const SysInfoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Infos Systèmes",
          style:
              TextStyle(color: Color(0xFFE1E5E7), fontWeight: FontWeight.bold),
        ),
        backgroundColor: const Color(0xFF1A1A1A),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(10),
        child: Column(
          children: [
            _buildCommandContainer("1. date",
                "Cette commande nous permet d'afficher la date et l'heure actuelle"),
            _buildCommandContainer("2. cal",
                "Cette commande nous permet d'afficher le calendrier de ce mois"),
            _buildCommandContainer("3. w",
                "Cette commande nous permet d'afficher qui est en ligne"),
            _buildCommandContainer("4. whoami",
                "Cette commande nous permet d'afficher sous quel utilisateur nous sommes connecté"),
            _buildCommandContainer("5. finger 'user'",
                "Cette commande nous permet d'afficher les information sur un utilisateur spécifique"),
            _buildCommandContainer("6. uname -a",
                "Cette commande nous permet de voir des information du système Linux"),
            _buildCommandContainer("7. cat /proc/cpuinfo",
                "Cette commande nous permet de voir les informations sur le cpu"),
            _buildCommandContainer("8. cat /proc/meminfo",
                "Cette commande nous permet de voir les informations sur la ram"),
            _buildCommandContainer("9. man 'command'",
                "Cette commande nous permet d'avoir tous les informations posssible sur une commande specifique / Manuel"),
            _buildCommandContainer("10. df",
                "Cette commande nous permet d'avoir des informations sur le disque"),
            _buildCommandContainer("11. du",
                "Cette commande nous permet de voir l'espace utilisé"),
            _buildCommandContainer("12. whereis 'app'",
                "Cette commande nous permet de voir les répertoire qu'occupe une application spécifique"),
            _buildCommandContainer("13. which 'app'",
                "Cette commande nous permet de voir quelle application sera éxecutée par défaut"),
            _buildCommandContainer("14. dpkg -i 'package.deb'",
                "Cette commande nous permet d'installer un packet (Debian)"),
            _buildCommandContainer("15. sudo apt update && apt upgrade",
                "Cette commande nous permet de mettre à jour tous les packets et le système Kali Linux"),
            _buildCommandContainer(
                "16. sudo apt remove 'packet_name' / apt remove --auto-remove 'packet_name'",
                "Cette commande nous permet de désinstaller un packet Kali Linux"),
            _buildCommandContainer(
                "17. apt purge 'packet_name' / apt purge --auto-remove 'packet_name'",
                "Cette commande nous permet de supprimer la configuration et les données du packet ou du logiciel"),
          ],
        ),
      ),
    );
  }

  Widget _buildCommandContainer(String title, String description) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        border: Border.all(color: const Color(0xFFFF2FC7), width: 2),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 20,
              color: Color(0xFFFF2FC7),
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 5),
          Text(description),
        ],
      ),
    );
  }
}

// ============================ TOP APPLICATIONS ============================
class TopAppScreen extends StatelessWidget {
  const TopAppScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Top 10 des Outils Hacking",
          style:
              TextStyle(color: Color(0xFFE1E5E7), fontWeight: FontWeight.bold),
        ),
        backgroundColor: const Color(0xFF1A1A1A),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(10),
        child: Column(
          children: [
            _buildToolContainer("1. Nmap",
                "Nmap est un outil de cartographie réseau le plus célèbre au monde. Il vous permet de découvrir les hotes actifs dans n'importe quel réseau et d'acquérir d'autres informations (telles que les port ouverts) pertinentes pour les test de pénétration"),
            _buildToolContainer("2. Wireshark",
                "Wireshark est un analyseur de réseau multiplateforme open source qui fonctionne sous Linux, OS X, BSD et Windows. Il est particulièrement utile pour savoir ce qui se passe dans votre réseau, ce qui explique son utilisation répandue dans les secteurs gouvernemental, corporatif et éducatif. Il fonctionne de manière similaire à tcpdump, mais Wireshark ajoute un excellente interface graphique qui vous permet de filtrer, organiser et ordonner les données capturées pour qu'elles prennent moins de temps à analyser"),
            _buildToolContainer("3. Metasploit",
                "Metasploit Framework est une plateforme basée sur Ruby utilisée pour développer, tester et exécuter des exploit contre des hotes distants. Il comprend une collection complète d'outils de sécurité utilisés pour les test de pénétration, ainsi qu'une puissante console en terminal appelée 'msfconsole' qui vous permet de trouver des cibles, de lancer des analyses, d'exploiter les failles de sécurité et de collecter toutes les données disponibles, il dispose meme d'un générateur de payload appelé 'msfvenom' qui vous permet de creer des payload(charges utiles) de toutes les plateformes(Android, Linux, Windows et IOS).Metasploit est disponible pour Linux et Windows et il est probablement l'un des outils d'audit de sécurité le plus puissant disponible gratuitement pour le marcheé de la sécurité informatique"),
            _buildToolContainer("4. Aircrack-NG",
                "Aircrack-NG est une suite logicielle de sécurié sans fil. Elle comprend un analyseur de paquets réseau, un cracker de réseaux WEP et WPA / WPA2-PSK ainsi qu'un autre ensemble d'outils d'audit sans fil. Voici les outils les plus populaires inclus dans la suite Aircrack-NG:\n\nAiremon-NG: Capture les paquets de spécifications souhaitées, et il est particulièrement utilie pour le dechiffrement du mot de passe\n\nAircrack-NG: Utilié pour déchiffrer le mot de passe, on peut utiliser des techniques statistique pour déchiffrer le WEP et les dictionnaires pour WPA/WPA2 après avoir capturé le handshake WPA\n\nAireplay-NG: Peut-etre utilisé pour générer ou accélérer le trafic du point d'accès ou routeur\n\nFonctionnalités principales:\n\nPris en charge des mots de passe WEP, WPA/WPA2\n\nDécryptage rapide des mots de passe WEP et WPA\n\nRécupération automatique des clés WEP"),
            _buildToolContainer("5. BeFF",
                "BeFF signifie (The Browser Exploitation Framework), un puissant outil de test de pénétration qui répose sur les vulnérabilités et les défauts des navigateurs pour exploiter l'hote. Contrairement aux autres outils de cybersécurité Kali, il se concentre sur le coté navigateur, y compris les attaques contre les clients mobiles et de bureau, vous permettant d'analyser l'exploitabilité de tout système Mac et Linux. Vous pourrez sélectionner les modules spécifiques en temps réel pour auditer la sécurité de votre navigateur.\n\nFonctionnalités principales:\n\nIntégration avec Metasploit\n\nReconnaissance d'hote et de réseau\n\nInterface web et console"),
            _buildToolContainer("6. SET",
                "Le Social Engineering Toolkit(connu sous le nom de SET) est un framework de test de pénétration open souce basé sur Python qui vous aidera à lancer des attaques d'ingénierie sociale en un rien de temps. Vous etes-vous déjà demandé comment pirater des comptes de réseaux sociaux ? Eh bien, SET a la réponse, il est indispensable pour ceux qui s'interessent au domaine de l'ingénierie sociale\n\nFonctionnalités principales:\n\nTests de pénétration rapides\n\nGénérateur d'attaques de phishing\n\nLancement d'attaques QRCode"),
            _buildToolContainer("7. John The Ripper",
                "John the Ripper est un outil de test cryptographique multiplateforme qui fonctionne sous Unix, Linux, Windows et MacOS. Il permet aux administrateurs système et aux testeurs de pénétration de sécurité de lancer des attaques par force brute pour tester la force de tout mot de passe système il peut etre utilisé pour tester des chiffrements tels que DES, SHA-1 et bien d'autres. Ses capacités à changer les méthodes de décryptage des mots de passe sont définies automatiquement, en fonction de l'algorithme détecté. Sous licecse et distribué sous la licence GPL, c'est un outil gratuit disponible pour tous ceux qui souhaitent test"),
            _buildToolContainer("8. Nikto",
                "Ecrit en Perl et inclus dans Kali Linux. Nikto fonctionne comme un complément à OpenVAS et autres scanneurs de vulnérabilités. Nikto permet au testeurs de pénétration et aux hackers éthiques d'effectuer une analyse complète du serveur web pour découvrir les failles et vulnérabilités de sécurité. Cette analyse de sécurité recueille des résultats en détectant les modèles de fichier et d'application non sécurisés, les logiciels serveur obsolètes et les noms de fichiers par défaut ainsi que les mauvaises configurations du serveur et des logiciels. Il inclut le support des proxys, de l'authentification basée sur l'hote, du chiffrement SSL et bien plus encore\n\nFonctionnalités principales:\n\nAnalyse multiples des ports sur un serveur\n\nAnalyse des répertoires CGI spécifiés\n\nIdentification des logiciels installés via les en-tetes, favicons et fichiers"),
            _buildToolContainer("9. THC HYDRA",
                "THC HYDRA est un outil de piratage gratuit sous licence AGPL v3.0, largement utilisé par ceux qui ont besoin de craquer par force brute les services d'authentification distants. Comme il prend en charge plus de 50 protocoles, c'est l'un des meilleurs outils pour tester vos niveaux de sécurité des motsz de passe dans tout type d'environnement serveur. Il fournit également une prise en charge pour la plupart des systèmes d'exploitation populaires comme Windows, Linux, Free BSD, Solaris et OS X\n\nFonctionnalités principales:\n\nPrise en charge de mutliples protocoles comme CVS, FTP, HTTP, HTPPS, HTTP-Proxy, IMAP, IRC, LDAP, MS-SQL, MySQL, etc.\n\nVitesse ultra-rapide de cassage de mots de passe"),
            _buildToolContainer("10. RainbowCrack",
                "RainbowCrack est un outil de cassage de mots de passe disponible pour les systèmes d'exploitation Windows et Linux. Contrairement aux autre outils de cassage de mots de passe, RainbowCrack utilise un algorithme de compromis temps-mémoire pour casser les hachages avec des grandes tables rainbow pré-calaculées qui aident à reduire le temps de cassage des mots de passe\n\nFonctionnalités principales:\n\nGénération, tri, conversion et recherche de tables arc-en-ciel\n\nPrise en charge de l'accélération GPU(Nvidia CUDA, AMD et OpenCL\n\nInterface disponible en terminal et conviviale avec GUI"),
          ],
        ),
      ),
    );
  }

  Widget _buildToolContainer(String title, String description) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        border: Border.all(color: const Color(0xFFFF2FC7), width: 2),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 24,
              color: Color(0xFFFF2FC7),
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 5),
          Text(description),
        ],
      ),
    );
  }
}

// ============================ TRY HACK ME ============================
class TryHackMeLabsScreen extends StatelessWidget {
  const TryHackMeLabsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Try Hack Me Labs",
          style:
              TextStyle(color: Color(0xFFE1E5E7), fontWeight: FontWeight.bold),
        ),
        backgroundColor: const Color(0xFF1A1A1A),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(10),
        child: Column(
          children: [
            _buildSectionTitle("Intro Rooms"),
            _buildUrlContainer("""https://tryhackme.com/room/hello
https://tryhackme.com/room/howtousetryhackme 
https://tryhackme.com/room/gettingstarted 
https://tryhackme.com/room/welcome
https://tryhackme.com/room/tutorial
https://tryhackme.com/room/openvpn
https://tryhackme.com/room/beginnerpathintro 
https://tryhackme.com/room/startingoutincybersec 
https://tryhackme.com/room/introtoresearch"""),
            _buildSectionTitle("Basics Rooms"),
            _buildUrlContainer("""https://tryhackme.com/room/linux2
https://tryhackme.com/room/linuxmodules
https://tryhackme.com/room/linuxfundamentalspart1
https://tryhackme.com/room/linuxfundamentalspart2
https://tryhackme.com/room/linuxfundamentalspart3
https://tryhackme.com/room/basicpentestingjt 
https://tryhackme.com/room/pentestingfundamentals 
https://tryhackme.com/room/principlesofsecurity 
https://tryhackme.com/room/ccpentesting
https://tryhackme.com/room/hackermethodology 
https://tryhackme.com/room/physicalsecurityintro 
https://tryhackme.com/room/linuxstrengthtraining 
https://tryhackme.com/room/catregex
https://tryhackme.com/room/openvas 
https://tryhackme.com/room/btmisp 
https://tryhackme.com/room/iso27001 
https://tryhackme.com/room/ultratech1"""),
            _buildSectionTitle("Recon"),
            _buildUrlContainer("""https://tryhackme.com/room/passiverecon 
https://tryhackme.com/room/activerecon 
https://tryhackme.com/room/contentdiscovery 
https://tryhackme.com/room/ohsint
https://tryhackme.com/room/shodan
https://tryhackme.com/room/googledorking 
https://tryhackme.com/room/searchlightosint 
https://tryhackme.com/room/webosint
https://tryhackme.com/room/sakura"""),
            _buildSectionTitle("Scripting"),
            _buildUrlContainer("""https://tryhackme.com/room/pythonbasics 
https://tryhackme.com/room/pythonplayground 
https://tryhackme.com/room/intropocscripting 
https://tryhackme.com/room/peakhill
https://tryhackme.com/room/javascriptbasics 
https://tryhackme.com/room/bashscripting
https://tryhackme.com/room/rust
https://tryhackme.com/room/yara"""),
            _buildSectionTitle("Networking"),
            _buildUrlContainer("""https://tryhackme.com/room/introtonetworking 
https://tryhackme.com/room/whatisnetworking 
https://tryhackme.com/room/bpnetworking 
https://tryhackme.com/room/introtolan 
https://tryhackme.com/room/httpindetail 
https://tryhackme.com/room/dnsindetail 
https://tryhackme.com/room/rfirmware"""),
            _buildSectionTitle("Tooling"),
            _buildUrlContainer("""https://tryhackme.com/room/metasploitintro 
https://tryhackme.com/room/rpmetasploit 
https://tryhackme.com/room/rptmux
https://tryhackme.com/room/tmuxremux
https://tryhackme.com/room/hydra
https://tryhackme.com/room/rpsublist3r 
https://tryhackme.com/room/toolboxvim 
https://tryhackme.com/room/learnowaspzap 
https://tryhackme.com/room/phishinghiddeneye 
https://tryhackme.com/room/rustscan
https://tryhackme.com/room/rpnessusredux 
https://tryhackme.com/room/nmap01
https://tryhackme.com/room/furthernmap 
https://tryhackme.com/room/tshark
https://tryhackme.com/room/ffuf
https://tryhackme.com/room/burpsuitebasics 
https://tryhackme.com/room/burpsuiterepeater"""),
            _buildSectionTitle("Crypto & Hashes"),
            _buildUrlContainer(
                """https://tryhackme.com/room/cryptographyfordummies 
https://tryhackme.com/room/crackthehash
https://tryhackme.com/room/crackthehashlevel2 
https://tryhackme.com/room/passwordsecurity 
https://tryhackme.com/room/agentsudoctf 
https://tryhackme.com/room/bruteit"""),
            _buildSectionTitle("Web"),
            _buildUrlContainer("""https://tryhackme.com/room/webfundamentals 
https://tryhackme.com/room/webappsec101
https://tryhackme.com/room/vulnerabilities101 
https://tryhackme.com/room/walkinganapplication 
https://tryhackme.com/room/owasptop10
https://tryhackme.com/room/owaspjuiceshop 
https://tryhackme.com/room/rpwebscanning 
https://tryhackme.com/room/owaspmutillidae 
https://tryhackme.com/room/webgoat
https://tryhackme.com/room/dvwa
https://tryhackme.com/room/vulnnet1 
https://tryhackme.com/room/juicydetails 
https://tryhackme.com/room/vulnversity 
https://tryhackme.com/room/injection 
https://tryhackme.com/room/lfibasics 
https://tryhackme.com/room/inclusion 
https://tryhackme.com/room/sqlilab 
https://tryhackme.com/room/learnssti 
https://tryhackme.com/room/sqlinjectionlm"""),
            _buildSectionTitle("Android"),
            _buildUrlContainer("https://tryhackme.com/room/androidhacking101"),
            _buildSectionTitle("Forensics"),
            _buildUrlContainer(
                """https://tryhackme.com/room/linuxserverforensics 
https://tryhackme.com/room/forensics
https://tryhackme.com/room/memoryforensics 
https://tryhackme.com/room/bpvolatility 
https://tryhackme.com/room/autopsy2ze0"""),
            _buildSectionTitle("Wifi Hacking"),
            _buildUrlContainer("https://tryhackme.com/room/wifihacking101"),
            _buildSectionTitle("Reverse Engineering"),
            _buildUrlContainer("""https://tryhackme.com/room/introtox8664
https://tryhackme.com/room/win64assembly
https://tryhackme.com/room/reverseengineering 
https://tryhackme.com/room/reverselfiles
https://tryhackme.com/room/jvmreverseengineering 
https://tryhackme.com/room/ccradare
https://tryhackme.com/room/ccghidra2 
https://tryhackme.com/room/aster
https://tryhackme.com/room/classicpasswd 
https://tryhackme.com/room/reloaded"""),
            _buildSectionTitle("Malware Analysis"),
            _buildUrlContainer("""https://tryhackme.com/room/historyofmalware 
https://tryhackme.com/room/malmalintroductory 
https://tryhackme.com/room/basicmalwarere 
https://tryhackme.com/room/malresearching
https://tryhackme.com/room/mma
https://tryhackme.com/room/c2carnage
https://tryhackme.com/room/dunklematerieptxc9"""),
            _buildSectionTitle("Privilege Escalation"),
            _buildUrlContainer("""https://tryhackme.com/room/linprivesc
https://tryhackme.com/room/linuxprivesc 
https://tryhackme.com/room/linuxprivescarena 
https://tryhackme.com/room/windows10privesc 
https://tryhackme.com/room/windowsprivescarena 
https://tryhackme.com/room/linuxagency"""),
            _buildSectionTitle("Windows"),
            _buildUrlContainer(
                """https://tryhackme.com/room/windowsfundamentals1xbx 
https://tryhackme.com/room/windowsfundamentals2x0x 
https://tryhackme.com/room/windowsfundamentals3xzx 
https://tryhackme.com/room/investigatingwindows 
https://tryhackme.com/room/investigatingwindows2 
https://tryhackme.com/room/investigatingwindows3 
https://tryhackme.com/room/blueprint
https://tryhackme.com/room/vulnnetactive 
https://tryhackme.com/room/anthem 
https://tryhackme.com/room/blue"""),
            _buildSectionTitle("BufferOverflow"),
            _buildUrlContainer("""https://tryhackme.com/room/bufferoverflowprep 
https://tryhackme.com/room/gatekeeper
https://tryhackme.com/room/chronicle 
https://tryhackme.com/room/introtopwntools"""),
            _buildSectionTitle("CTF Facile"),
            _buildUrlContainer("""https://tryhackme.com/room/overlayfs
https://tryhackme.com/room/gamingserver
https://tryhackme.com/room/psychobreak
https://tryhackme.com/room/cowboyhacker 
https://tryhackme.com/room/ctf
https://tryhackme.com/room/rrootme
https://tryhackme.com/room/attackerkb
https://tryhackme.com/room/picklerick
https://tryhackme.com/room/c4ptur3th3fl4g 
https://tryhackme.com/room/bsidesgtlibrary 
https://tryhackme.com/room/bsidesgtthompson 
https://tryhackme.com/room/easyctf
https://tryhackme.com/room/lazyadmin
https://tryhackme.com/room/bsidesgtanonforce 
https://tryhackme.com/room/ignite
https://tryhackme.com/room/wgelctf
https://tryhackme.com/room/kenobi
https://tryhackme.com/room/bsidesgtdav
https://tryhackme.com/room/ninjaskills
https://tryhackme.com/room/ice
https://tryhackme.com/room/lianyu
https://tryhackme.com/room/thecodcaper
https://tryhackme.com/room/blaster
https://tryhackme.com/room/encryptioncrypto101 
https://tryhackme.com/room/brooklynninenine 
https://tryhackme.com/room/yearoftherabbit 
https://tryhackme.com/room/jackofalltrades 
https://tryhackme.com/room/madness
https://tryhackme.com/room/kothfoodctf 
https://tryhackme.com/room/easypeasyctf 
https://tryhackme.com/room/tonythetiger 
https://tryhackme.com/room/ctfcollectionvol1 
https://tryhackme.com/room/smaggrotto 
https://tryhackme.com/room/couch
https://tryhackme.com/room/source
https://tryhackme.com/room/overpass
https://tryhackme.com/room/pokemon
https://tryhackme.com/room/bolt
https://tryhackme.com/room/overpass2hacked 
https://tryhackme.com/room/kiba
https://tryhackme.com/room/poster
https://tryhackme.com/room/chocolatefactory 
https://tryhackme.com/room/startup
https://tryhackme.com/room/chillhack 
https://tryhackme.com/room/colddboxeasy 
https://tryhackme.com/room/glitch 
https://tryhackme.com/room/allinonemj 
https://tryhackme.com/room/archangel 
https://tryhackme.com/room/cyborgt8 
https://tryhackme.com/room/lunizzctfnd 
https://tryhackme.com/room/badbyte 
https://tryhackme.com/room/teamcw
https://tryhackme.com/room/vulnnetnode 
https://tryhackme.com/room/vulnnetinternal 
https://tryhackme.com/room/atlas
https://tryhackme.com/room/vulnnetroasted 
https://tryhackme.com/room/catpictures 
https://tryhackme.com/room/mustacchio"""),
            _buildSectionTitle("CTF Moyen"),
            _buildUrlContainer("""https://tryhackme.com/room/road
https://tryhackme.com/room/mrrobot
https://tryhackme.com/room/goldeneye
https://tryhackme.com/room/stuxctf
https://tryhackme.com/room/boilerctf2
https://tryhackme.com/room/jokerctf
https://tryhackme.com/room/biohazard
https://tryhackme.com/room/breakit
https://tryhackme.com/room/willow
https://tryhackme.com/room/marketplace
https://tryhackme.com/room/nax
https://tryhackme.com/room/mindgames
https://tryhackme.com/room/anonymous
https://tryhackme.com/room/blog
https://tryhackme.com/room/wonderland
https://tryhackme.com/room/0day
https://tryhackme.com/room/bsidesgtdevelpy 
https://tryhackme.com/room/ctfcollectionvol2 
https://tryhackme.com/room/cmess
https://tryhackme.com/room/dejavu
https://tryhackme.com/room/hackernote
https://tryhackme.com/room/dogcat
https://tryhackme.com/room/convertmyvideo
https://tryhackme.com/room/kothhackers
https://tryhackme.com/room/revenge
https://tryhackme.com/room/harder
https://tryhackme.com/room/haskhell
https://tryhackme.com/room/undiscoveredup
https://tryhackme.com/room/breakoutthecage1 
https://tryhackme.com/room/theimpossiblechallenge 
https://tryhackme.com/room/lookingglass
https://tryhackme.com/room/recovery
https://tryhackme.com/room/relevant
https://tryhackme.com/room/ghizerctf
https://tryhackme.com/room/mnemonic
https://tryhackme.com/room/wwbuddy
https://tryhackme.com/room/theblobblog
https://tryhackme.com/room/cooctusadventures 
https://tryhackme.com/room/ctfonepiece65
https://tryhackme.com/room/toc2
https://tryhackme.com/room/nerdherd
https://tryhackme.com/room/kuberneteschalltdi2020 
https://tryhackme.com/room/theserverfromhell 
https://tryhackme.com/room/jacobtheboss
https://tryhackme.com/room/unbakedpie 
https://tryhackme.com/room/bookstoreoc 
https://tryhackme.com/room/overpass3hosting 
https://tryhackme.com/room/battery
https://tryhackme.com/room/madeyescastle 
https://tryhackme.com/room/enpass
https://tryhackme.com/room/sustah
https://tryhackme.com/room/somesint
https://tryhackme.com/room/tokyoghoul666 
https://tryhackme.com/room/watcher
https://tryhackme.com/room/broker
https://tryhackme.com/room/inferno
https://tryhackme.com/room/vulnnetdotpy 
https://tryhackme.com/room/wekorra
https://tryhackme.com/room/pylonzf
https://tryhackme.com/room/thegreatescape 
https://tryhackme.com/room/safezone
https://tryhackme.com/room/nahamstore 
https://tryhackme.com/room/sweettoothinc 
https://tryhackme.com/room/cmspit
https://tryhackme.com/room/superspamr 
https://tryhackme.com/room/thatstheticket 
https://tryhackme.com/room/debug
https://tryhackme.com/room/redstoneonecarat 
https://tryhackme.com/room/coldvvars 
https://tryhackme.com/room/metamorphosis 
https://tryhackme.com/room/sqhell
https://tryhackme.com/room/fortress 
https://tryhackme.com/room/cybercrafted"""),
            _buildSectionTitle("CTF Difficile"),
            _buildUrlContainer("""https://tryhackme.com/room/m4tr1xexitdenied 
https://tryhackme.com/room/motunui
https://tryhackme.com/room/spring
https://tryhackme.com/room/brainpan
https://tryhackme.com/room/borderlands
https://tryhackme.com/room/hc0nchristmasctf 
https://tryhackme.com/room/dailybugle
https://tryhackme.com/room/retro
https://tryhackme.com/room/jeff
https://tryhackme.com/room/racetrackbank 
https://tryhackme.com/room/davesblog
https://tryhackme.com/room/cherryblossom 
https://tryhackme.com/room/cct2019
https://tryhackme.com/room/ironcorp
https://tryhackme.com/room/carpediem1
https://tryhackme.com/room/ra
https://tryhackme.com/room/yotf
https://tryhackme.com/room/forbusinessreasons 
https://tryhackme.com/room/anonymousplayground 
https://tryhackme.com/room/misguidedghosts 
https://tryhackme.com/room/theseus
https://tryhackme.com/room/internal 
https://tryhackme.com/room/yearofthedog 
https://tryhackme.com/room/inacave 
https://tryhackme.com/room/yearoftheowl 
https://tryhackme.com/room/yearofthepig 
https://tryhackme.com/room/envizon 
https://tryhackme.com/room/gamebuzz 
https://tryhackme.com/room/fusioncorp
https://tryhackme.com/room/crocccrew
https://tryhackme.com/room/uranium
https://tryhackme.com/room/yearofthejellyfish 
https://tryhackme.com/room/rocket
https://tryhackme.com/room/squidgameroom 
https://tryhackme.com/room/enterprize 
https://tryhackme.com/room/adana
https://tryhackme.com/room/vulnnetdotjar"""),
            _buildSectionTitle("Misc"),
            _buildUrlContainer("""https://tryhackme.com/room/solar
https://tryhackme.com/room/django
https://tryhackme.com/room/githappens
https://tryhackme.com/room/meltdownexplained 
https://tryhackme.com/room/bpsplunk
https://tryhackme.com/room/linuxbackdoors
https://tryhackme.com/room/thefindcommand
https://tryhackme.com/room/jupyter101
https://tryhackme.com/room/geolocatingimages 
https://tryhackme.com/room/torforbeginners 
https://tryhackme.com/room/tomghost
https://tryhackme.com/room/dllhijacking
https://tryhackme.com/room/iotintro
https://tryhackme.com/room/attackingics1
https://tryhackme.com/room/attackingics2
https://tryhackme.com/room/printerhacking101
https://tryhackme.com/room/dnsmanipulation 
https://tryhackme.com/room/flask
https://tryhackme.com/room/mitre
https://tryhackme.com/room/magician
https://tryhackme.com/room/jpgchat
https://tryhackme.com/room/sudovulnssamedit 
https://tryhackme.com/room/cve202141773
https://tryhackme.com/room/binaryheaven
https://tryhackme.com/room/gitandcrumpets
https://tryhackme.com/room/polkit
https://tryhackme.com/room/hipflask
https://tryhackme.com/room/bypassdisablefunctions 
https://tryhackme.com/room/wordpresscve202129447 
https://tryhackme.com/room/linuxfunctionhooking 
https://tryhackme.com/room/revilcorp
https://tryhackme.com/room/sudovulnsbof 
https://tryhackme.com/room/sudovulnsbypass"""),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 20),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 30,
          color: Color(0xFFFF2FC7),
          fontWeight: FontWeight.bold,
          fontStyle: FontStyle.italic,
        ),
      ),
    );
  }

  Widget _buildUrlContainer(String urls) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        border: Border.all(color: const Color(0xFFFF2FC7), width: 2),
        borderRadius: BorderRadius.circular(10),
      ),
      child: SelectableText(
        urls,
        style: const TextStyle(fontSize: 18),
      ),
    );
  }
}

// ============================ WIFI HACKING ============================
class WifiHackScreen extends StatelessWidget {
  const WifiHackScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Pirater Wifi",
          style:
              TextStyle(color: Color(0xFFE1E5E7), fontWeight: FontWeight.bold),
        ),
        backgroundColor: const Color(0xFF1A1A1A),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Pour ce piratage on va utiliser Aircrack-NG",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                fontStyle: FontStyle.italic,
              ),
            ),
            const SizedBox(height: 10),
            _buildCommandContainer("1. iwconfig",
                "Cette commande nous permet d'identifier la carte wifi la plupart c'est le 'wlan0'"),
            _buildCommandContainer("2. airmon-ng check kill",
                "Cette commande nous permet de tuer les processus genants"),
            _buildCommandContainer("3. airmon-ng start [nom_de_l'interface]",
                "Cette commande nous permet d'activer le mode monitor qui va nous permettre de faire les injections"),
            _buildCommandContainer("4. rfkill unblock 1",
                "Cette commande nous permet de débloquer l'interface réseau"),
            _buildCommandContainer(
                "5. airodump-ng [nom_interface_monitoring_activé]",
                "Cette commande nous permet de scanner les réseaux que à proximités sa dépend de notre carte\n\nBSSID: Adresse Mac des routeurs\n\nCH: Canal (Channel)\n\nESSID: Nom du réseau ou des routeurs\n\nPWR: Puissance du signal\n\nN.B: Ecrivez le BSSID et numéro de CANAL du réseau ciblé quelque part"),
            _buildCommandContainer(
                "6. airodump-ng -c [channel] --bssid [bssid_écrit] -w nom_output [interface_monitor]",
                "Cette commande nous permet de capturer les packets\n\n-c: Canal du réseau cible\n\n--bssid: bssid du réseau cible\n\n-w: Fichier de sortie après récuperation de packets\n\nN.B: Il faut attendre qu'un client se connecte pour capturer le handshake"),
            _buildCommandContainer(
                "7. aireplay-ng  -O 5 -a [BSSID_routeur] -c [BSSID_client] [interface_monitoring]",
                "Cette commande nous permet d'accélé le processus de déconnexion de client avec une attaque Deauth\n\n-O 5: 5 packets deauth vont etre envoyé\n\n-a: bssid du routeur ciblé\n\n-c: bssid du client affiché en bas de station\n\nN.B Si réussie, airodump-ng affichera en haut 'WPA_Handshake"),
            _buildCommandContainer(
                "8. gzip -d /usr/share/wordlists/rockyou.txt.gz",
                "Cette commande nous permet de décompresser la wordlist rockyou qui sera utilisé pour tester les mot de passes à l'interieur du fichier"),
            _buildCommandContainer(
                "9. aircrack-ng -w [chemin_wordlist] [fichier_output.cap]",
                "Cette commande nous permet de Cracker le handshake déjà recuperer avec un dictionnaire\n\n-w: fichier contenant les mots de passes ou wordlist dans notre cas on a utilisé rockyou.txt avec le chemin /usr/share/wordlists/rockyou.txt\n\n[fichier_output]: est le fichier de sortie vous allez trouvez plusieurs fichier nous on besoin du fichier en .cap"),
          ],
        ),
      ),
    );
  }

  Widget _buildCommandContainer(String title, String description) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        border: Border.all(color: const Color(0xFFFF2FC7), width: 2),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 20,
              color: Color(0xFFFF2FC7),
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 5),
          Text(description),
        ],
      ),
    );
  }
}

// ============================ WIRESHARK ============================
class WiresharkCourseScreen extends StatelessWidget {
  const WiresharkCourseScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Wireshark",
          style:
              TextStyle(color: Color(0xFFE1E5E7), fontWeight: FontWeight.bold),
        ),
        backgroundColor: const Color(0xFF1A1A1A),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildInfoContainer(
                "La principale fonction de 'Wireshark' est de capturer les données transitant par le réseau, que ce soit des images ou des sites internet visités par l'utilisateur...etc\n\nCet outil est important pour ceux qui veulent entrer dans le monde de la sécurité de l'information et protéger leurs réseaux\n\nExécution de l'outil:\n\nVous pouvez exécuter l'outil via l'interface du terminal en saisissant cette commande:\n\nsudo wireshark"),

            // Image de l'interface principale de Wireshark
            _buildImageContainer("assets/images/wireshark/wire1.png",
                "Interface principale de Wireshark"),

            _buildInfoContainer(
                "Ou rendez-vous sur l'icone Kali Linux en haut à gauche de l'écran, puis depuis la section Outils 'Sniffing & Spoofing', choisissez l'outil 'Wireshark'"),

            const Padding(
              padding: EdgeInsets.symmetric(vertical: 10),
              child: Text(
                "Sélection de l'Interface",
                style: TextStyle(
                  fontSize: 18,
                  color: Color(0xFFFF2FC7),
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
            ),

            _buildInfoContainer(
                "Comme vous le remarquez sur l'image ci-dessous, il y a le mot 'eth0' et 'wlan0', et il y a un graphique devant eux qui symbolise la réception des données. Ces deux mots font référence au réseau Wi-Fi du système Kali Linux. Choisissez l'une de ces deux options"),

            // Image de sélection d'interface
            _buildImageContainer("assets/images/wireshark/wire2.png",
                "Sélection de l'interface réseau"),

            _buildInfoContainer(
                "Remarque:\n\nSi vous utilisez un système Kali Linux par défaut, vous aurez besoin d'un adaptateur Wi-Fi sans fil pour exécuter l'analyse"),

            const Padding(
              padding: EdgeInsets.symmetric(vertical: 10),
              child: Text(
                "Démarrage de la Capture",
                style: TextStyle(
                  fontSize: 18,
                  color: Color(0xFFFF2FC7),
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
            ),

            _buildInfoContainer(
                "Maintenant, l'interface d'analyse du programme nous est apparue. On est actuellement dans l'état d'analyse, pour exécuter votre analyse des appareils existants, cliquez sur cette icone indiquée par la flèche et vous remarquerez que la couleur de l'icone avant le scan sera bleue, et pour arreter le scan, cliquez sur la cas rouge."),

            // Image du démarrage de capture
            _buildImageContainer("assets/images/wireshark/wire3.png",
                "Bouton de démarrage de capture"),

            const Padding(
              padding: EdgeInsets.symmetric(vertical: 10),
              child: Text(
                "Analyse des Paquets",
                style: TextStyle(
                  fontSize: 18,
                  color: Color(0xFFFF2FC7),
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
            ),

            _buildInfoContainer(
                "Vous remarquerez dans la première case qu'il y a des couleurs, ces couleurs on plusieurs significations, par exemple la couleur jaune clair indique les appareils sur le réseau et lorque vous cliquerez sur l'appareil vous remarquerez dans la case en dessous quelque informations liées à cet appareil tels que: adresse Mac et type de téléphone"),

            // Image de l'analyse des paquets
            _buildImageContainer("assets/images/wireshark/wire4.png",
                "Analyse des paquets capturés"),

            const Padding(
              padding: EdgeInsets.symmetric(vertical: 10),
              child: Text(
                "Code Couleur",
                style: TextStyle(
                  fontSize: 18,
                  color: Color(0xFFFF2FC7),
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
            ),

            _buildInfoContainer(
                "Pour en savoir plus sur les couleurs et leur fonction, cliquez le mot 'View' en haut"),

            // Image du menu View
            _buildImageContainer("assets/images/wireshark/wireview.jpg",
                "Menu View de Wireshark"),

            _buildInfoContainer(
                "Puis cliquez sur 'Coloring Rules' pour vous montrer cette interface"),

            // Image des règles de couleur
            _buildImageContainer("assets/images/wireshark/wirecolor.jpg",
                "Règles de coloration des paquets"),

            _buildInfoContainer(
                "Vous pouvez maintenant connaitre le détail des couleurs, et vous pouvez trier ce que vous voulez vérifier simplement en cochant la case à cocher puis 'OK'"),

            const Padding(
              padding: EdgeInsets.symmetric(vertical: 10),
              child: Text(
                "Filtres Wireshark",
                style: TextStyle(
                  fontSize: 18,
                  color: Color(0xFFFF2FC7),
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
            ),

            _buildInfoContainer(
                "Wireshark dispose de filtres puissants pour analyser le trafic spécifique. Voici quelques filtres utiles:\n\n"
                "• http - Filtre le trafic HTTP\n"
                "• tcp.port == 80 - Traffic sur le port 80\n"
                "• ip.addr == 192.168.1.1 - Traffic vers/adepuis une IP spécifique\n"
                "• dns - Traffic DNS uniquement"),

            const Padding(
              padding: EdgeInsets.symmetric(vertical: 10),
              child: Text(
                "Analyse Avancée",
                style: TextStyle(
                  fontSize: 18,
                  color: Color(0xFFFF2FC7),
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
            ),

            _buildInfoContainer(
                "Pour effectuer le scan, cliquez sur l'icone d'engrenage noir indiqué par la flèche dans l'image ci-dessus, puis sélectionner 'wlan0' ou 'eth0' selon la sélection précédente, puis appuyer sur 'Start' pour lancer le scan."),

            // Image de l'analyse avancée
            _buildImageContainer("assets/images/wireshark/wirescan.jpg",
                "Outils d'analyse avancée"),

            const Padding(
              padding: EdgeInsets.symmetric(vertical: 10),
              child: Text(
                "Statistiques et Rapports",
                style: TextStyle(
                  fontSize: 18,
                  color: Color(0xFFFF2FC7),
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
            ),

            _buildInfoContainer(
                "Wireshark propose des outils statistiques avancés pour analyser le trafic réseau:\n\n"
                "• Statistics > Protocol Hierarchy - Hiérarchie des protocoles\n"
                "• Statistics > Conversations - Conversations réseau\n"
                "• Statistics > IO Graphs - Graphiques de trafic\n"
                "• Statistics > HTTP - Statistiques HTTP détaillées"),

            // Image des statistiques
            _buildImageContainer("assets/images/wireshark/wire5.png",
                "Menu des statistiques de Wireshark"),

            const Padding(
              padding: EdgeInsets.symmetric(vertical: 10),
              child: Text(
                "Exportation des Données",
                style: TextStyle(
                  fontSize: 18,
                  color: Color(0xFFFF2FC7),
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
            ),

            _buildInfoContainer(
                "Vous pouvez exporter les données capturées pour une analyse ultérieure:\n\n"
                "• File > Export > JSON/CSV/XML - Export dans différents formats\n"
                "• File > Export Packet Dissections - Export des paquets\n"
                "• File > Save As - Sauvegarde du fichier de capture"),

            // Image de l'exportation
            _buildImageContainer("assets/images/wireshark/wire6.png",
                "Options d'exportation des données"),

            // Section de résumé
            _buildInfoContainer(
                "Wireshark est un outil essentiel pour tout professionnel de la sécurité réseau. "
                "Maîtriser Wireshark vous permettra de:\n\n"
                "• Détecter les anomalies réseau\n"
                "• Analyser les attaques en temps réel\n"
                "• Déboguer les problèmes réseau\n"
                "• Auditer la sécurité des applications"),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoContainer(String text) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        border: Border.all(color: const Color(0xFFFF2FC7), width: 2),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Text(text),
    );
  }

  Widget _buildImageContainer(String imagePath, String description) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 15),
      child: Column(
        children: [
          Container(
            decoration: BoxDecoration(
              border: Border.all(color: const Color(0xFFFF2FC7), width: 2),
              borderRadius: BorderRadius.circular(10),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.asset(
                imagePath,
                fit: BoxFit.contain,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    height: 200,
                    color: Colors.grey[800],
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(Icons.image_not_supported,
                            size: 50, color: Colors.grey),
                        const SizedBox(height: 10),
                        const Text(
                          'Image non trouvée',
                          style: TextStyle(color: Colors.grey),
                        ),
                        Text(
                          'Placez: $imagePath',
                          style:
                              const TextStyle(color: Colors.grey, fontSize: 12),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ),
          const SizedBox(height: 5),
          Text(
            description,
            style: const TextStyle(
              fontSize: 14,
              color: Colors.grey,
              fontStyle: FontStyle.italic,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
