import 'package:material_ui/material_ui.dart';

import 'story_circle.dart';

class StoriesList extends StatelessWidget {
  const StoriesList({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 105,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 8),
        itemCount: 10,
        itemBuilder: (context, index) {
          return StoryCircle(
            username: 'Usuari ${index + 1}',
            imageUrl: 'https://picsum.photos/100?random=$index',
          );
        },
      ),
    );
  }
}
