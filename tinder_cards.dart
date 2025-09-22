import 'package:flutter/material.dart';
import 'package:scrumlab_flutter_tindercard/scrumlab_flutter_tindercard.dart';

class TinderCards extends StatefulWidget {
  const TinderCards({super.key});

  @override
  State<TinderCards> createState() => _TinderCardsState();
}

class _TinderCardsState extends State<TinderCards> with TickerProviderStateMixin {
  final List<String> _images = [
    'assets/a.jpeg',
    'assets/c.jpeg',
    'assets/e.jpeg',
    'assets/d.jpeg',
    'assets/f.jpeg',
  ];

  late final CardController _controller; // <--- declare as late field

  @override
  void initState() {
    super.initState();
    _controller = CardController(); // <--- initialize once here
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: TinderSwapCard(
          swipeDown: true,
          swipeUp: true,
          orientation: AmassOrientation.bottom,
          totalNum: _images.length,
          stackNum: 3,
          maxWidth: MediaQuery.of(context).size.width * 0.9,
          minWidth: MediaQuery.of(context).size.width * 0.8,
          maxHeight: MediaQuery.of(context).size.height * 0.9,
          minHeight: MediaQuery.of(context).size.height * 0.8,
          cardController: _controller, // <--- use here

          cardBuilder: (context, index) {
            if (index < 0 || index >= _images.length) {
              return const SizedBox.shrink();
            }
            return Card(
              shape: RoundedRectangleBorder(
               borderRadius: BorderRadius.circular(10)
              ),
              clipBehavior: Clip.antiAliasWithSaveLayer,
              color: Colors.white,
              child: Image.asset(_images[index],),
            );
          },

          swipeCompleteCallback: (CardSwipeOrientation orientation, int index) {
            if (index >= 0 && index < _images.length) {
              debugPrint('Swiped: ${_images[index]}');
            }
          },
        ),
      ),
    );
  }
}
