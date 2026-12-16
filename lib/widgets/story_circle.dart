import 'package:material_ui/material_ui.dart';

class StoryCircle extends StatelessWidget {
  final String username;
  final String imageUrl;

  const StoryCircle({
    super.key,
    required this.username,
    required this.imageUrl,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 6.0),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(2.5),
            decoration: BoxDecoration(
            shape: BoxShape.rectangle,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.white, width: 2),
            gradient: const LinearGradient(
              colors: [
                Color.fromARGB(255, 145, 140, 140),
                Color.fromARGB(255, 196, 218, 220),
              ],
              begin: Alignment.bottomLeft,
              end: Alignment.topRight,
            ),
          ),
            child: Container(
              padding: const EdgeInsets.all(2),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(9),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(7),
                child: Image.network(
                  imageUrl,
                  width: 56,
                  height: 72,
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),
          const SizedBox(height: 4),
          Text(
            username,
            style: const TextStyle(fontSize: 8),
          ),
        ],
      ),
    );
  }
}