import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

// ---------------------------------------------------------------
// ROOT APP
// ---------------------------------------------------------------
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(title: 'Flutter layout demo', home: HomePage());
  }
}

// ---------------------------------------------------------------
// HOME PAGE
// ---------------------------------------------------------------
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Flutter layout demo')),
      // ListView lets the page scroll on small screens
      body: ListView(
        children: const [
          Image(
            image: AssetImage('images/lake.jpg'),
            width: 600,
            height: 240,
            fit: BoxFit.cover,
          ),
          TitleSection(
            name: 'Oeschinen Lake Campground',
            location: 'Kandersteg, Switzerland',
          ),
          ButtonSection(),
          TextSection(
            description:
                'Lake Oeschinen lies at the foot of the Blüemlisalp in the '
                'Bernese Alps. Situated 1,578 meters above sea level, it '
                'is one of the larger Alpine Lakes. A gondola ride from '
                'Kandersteg, followed by a half-hour walk through pastures '
                'and pine forest, leads you to the lake, which warms to 20 '
                'degrees Celsius in the summer. Activities enjoyed here '
                'include rowing, and riding the summer toboggan run.',
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------
// TITLE SECTION
// ---------------------------------------------------------------
class TitleSection extends StatelessWidget {
  const TitleSection({super.key, required this.name, required this.location});

  final String name;
  final String location;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(32),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Text(
                    name,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
                Text(location, style: TextStyle(color: Colors.grey[500])),
              ],
            ),
          ),
          // Interactive star and counter
          const FavoriteWidget(),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------
// FAVORITE WIDGET (stateful): tap the star to toggle favorite
// ---------------------------------------------------------------
class FavoriteWidget extends StatefulWidget {
  const FavoriteWidget({super.key});

  @override
  State<FavoriteWidget> createState() => _FavoriteWidgetState();
}

class _FavoriteWidgetState extends State<FavoriteWidget> {
  bool _isFavorited = true;
  int _favoriteCount = 41;

  void _toggleFavorite() {
    setState(() {
      if (_isFavorited) {
        _favoriteCount -= 1;
        _isFavorited = false;
      } else {
        _favoriteCount += 1;
        _isFavorited = true;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          padding: const EdgeInsets.all(0),
          child: IconButton(
            padding: const EdgeInsets.all(0),
            alignment: Alignment.center,
            icon: (_isFavorited
                ? const Icon(Icons.star)
                : const Icon(Icons.star_border)),
            color: Colors.red[500],
            onPressed: _toggleFavorite,
          ),
        ),
        // Fixed width stops the row "jumping" between 40 and 41
        SizedBox(width: 18, child: Text('$_favoriteCount')),
      ],
    );
  }
}

// ---------------------------------------------------------------
// BUTTON SECTION (CALL, ROUTE, SHARE) with navigation
// ---------------------------------------------------------------
class ButtonSection extends StatelessWidget {
  const ButtonSection({super.key});

  @override
  Widget build(BuildContext context) {
    final Color color = Theme.of(context).colorScheme.primary;

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        ButtonWithText(
          color: color,
          icon: Icons.call,
          label: 'CALL',
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const CallPage()),
            );
          },
        ),
        ButtonWithText(
          color: color,
          icon: Icons.near_me,
          label: 'ROUTE',
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const RoutePage()),
            );
          },
        ),
        ButtonWithText(
          color: color,
          icon: Icons.share,
          label: 'SHARE',
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const SharePage()),
            );
          },
        ),
      ],
    );
  }
}

class ButtonWithText extends StatelessWidget {
  const ButtonWithText({
    super.key,
    required this.color,
    required this.icon,
    required this.label,
    required this.onTap,
  });

  final Color color;
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    // InkWell makes the whole column tappable
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.all(8),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: color),
            Padding(
              padding: const EdgeInsets.only(top: 8),
              child: Text(
                label,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w400,
                  color: color,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------
// TEXT SECTION
// ---------------------------------------------------------------
class TextSection extends StatelessWidget {
  const TextSection({super.key, required this.description});

  final String description;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(32),
      child: Text(description, softWrap: true),
    );
  }
}

// ---------------------------------------------------------------
// CALL PAGE: scrollable list of cards (name + phone number)
// ---------------------------------------------------------------
class CallPage extends StatelessWidget {
  const CallPage({super.key});

  // Sample data (change to any names/numbers you like)
  final List<Map<String, String>> contacts = const [
    {'name': 'Alice Uwase', 'phone': '+250 788 111 111'},
    {'name': 'Eric Mugisha', 'phone': '+250 788 222 222'},
    {'name': 'Grace Ineza', 'phone': '+250 788 333 333'},
    {'name': 'David Niyonzima', 'phone': '+250 788 444 444'},
    {'name': 'Sandrine Mukamana', 'phone': '+250 788 555 555'},
    {'name': 'Patrick Habimana', 'phone': '+250 788 666 666'},
    {'name': 'Claudine Uwimana', 'phone': '+250 788 777 777'},
    {'name': 'Jean Bosco', 'phone': '+250 788 888 888'},
    {'name': 'Aline Umutoni', 'phone': '+250 788 999 999'},
    {'name': 'Kevin Nkurunziza', 'phone': '+250 788 000 000'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Call')),
      // ListView.builder is scrollable and builds items on demand
      body: ListView.builder(
        padding: const EdgeInsets.all(8),
        itemCount: contacts.length,
        itemBuilder: (context, index) {
          final contact = contacts[index];
          return Card(
            elevation: 3,
            margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 8),
            child: ListTile(
              leading: CircleAvatar(child: Text(contact['name']![0])),
              title: Text(
                contact['name']!,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Text(contact['phone']!),
              trailing: const Icon(Icons.call, color: Colors.green),
            ),
          );
        },
      ),
    );
  }
}

// ---------------------------------------------------------------
// ROUTE PAGE and SHARE PAGE: both show an image
// ---------------------------------------------------------------
class RoutePage extends StatelessWidget {
  const RoutePage({super.key});

  @override
  Widget build(BuildContext context) {
    return const ImagePage(title: 'Route', imagePath: 'images/lake.jpg');
  }
}

class SharePage extends StatelessWidget {
  const SharePage({super.key});

  @override
  Widget build(BuildContext context) {
    return const ImagePage(title: 'Share', imagePath: 'images/lake.jpg');
  }
}

// Reusable page that shows a title and an image
class ImagePage extends StatelessWidget {
  const ImagePage({super.key, required this.title, required this.imagePath});

  final String title;
  final String imagePath;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Image.asset(imagePath),
        ),
      ),
    );
  }
}
