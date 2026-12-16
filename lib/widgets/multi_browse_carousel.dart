import 'package:material_ui/material_ui.dart';

class MultiBrowseCarousel extends StatefulWidget {
  final int idPublication;
  final String imageUrl;

  const MultiBrowseCarousel({
    super.key,
    required this.idPublication,
    required this.imageUrl,
  });

  @override
  State<MultiBrowseCarousel> createState() => _MultiBrowseCarouselState();
}

class _MultiBrowseCarouselState extends State<MultiBrowseCarousel> {
  final CarouselController _controller = CarouselController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final images = <String>[
      widget.imageUrl,
      for (var i = 1; i <= 4; i++)
        'https://picsum.photos/id/${widget.idPublication * 10 + i}/500/800',
    ];

    return CarouselView.weighted(
      controller: _controller,
      flexWeights: const <int>[1, 2, 5, 2, 1],
      itemSnapping: true,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      children: List<Widget>.generate(
        images.length,
        (int index) => Image.network(images[index], fit: BoxFit.cover),
      ),
    );
  }
}