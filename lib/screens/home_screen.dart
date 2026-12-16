import 'package:material_ui/material_ui.dart';

import '../widgets/post_card.dart';
import '../widgets/story_list.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0.5,
        title: const Text(
          'MateBlue',
          style: TextStyle(color: Colors.black, fontSize: 26, fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.favorite_border, color: Colors.black),
            onPressed: () {},
          ),
        ],
      ),
      body: Column(
        children: [
          const StoriesList(),
          const Divider(height: 1, color: Colors.grey),
          Expanded(
            child: ListView.builder(
              itemCount: 5,
              itemBuilder: (context, index) {
                return PostCard(
                  username: 'Usuari ${index + 1}',
                  avatarUrl: 'https://picsum.photos/id/${index + 200}/100/100',
                  caption: 'Caption de la publicació ${index + 1}',
                  idPublication: index,
                  imageUrl: 'https://picsum.photos/id/${index + 100}/500/800',
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}