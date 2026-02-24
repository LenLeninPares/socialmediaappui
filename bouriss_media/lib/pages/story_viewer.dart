import 'package:flutter/material.dart';
import '../api/post_service.dart';

class StoryViewerPage extends StatefulWidget {
  final List<MyDay> stories;
  final int initialIndex;

  const StoryViewerPage({
    Key? key,
    required this.stories,
    required this.initialIndex,
  }) : super(key: key);

  @override
  State<StoryViewerPage> createState() => _StoryViewerPageState();
}

class _StoryViewerPageState extends State<StoryViewerPage> with TickerProviderStateMixin {
  late int _currentIndex;
  late List<AnimationController> _storyControllers;

  @override
  void initState() {
    super.initState();
    _currentIndex = widget.initialIndex;
    _initializeStoryControllers();
  }

  void _initializeStoryControllers() {
    _storyControllers = List.generate(
      widget.stories.length,
      (index) => AnimationController(
        duration: const Duration(seconds: 5),
        vsync: this,
      ),
    );

    // Start the first story
    if (_storyControllers.isNotEmpty) {
      _storyControllers[_currentIndex].forward();
    }
  }

  void _goToNextStory() {
    if (_currentIndex < widget.stories.length - 1) {
      _storyControllers[_currentIndex].stop();
      _currentIndex++;
      _storyControllers[_currentIndex].forward(from: 0.0);
      setState(() {});
    } else {
      Navigator.pop(context);
    }
  }

  void _goToPreviousStory() {
    if (_currentIndex > 0) {
      _storyControllers[_currentIndex].stop();
      _currentIndex--;
      _storyControllers[_currentIndex].forward(from: 0.0);
      setState(() {});
    }
  }

  @override
  void dispose() {
    for (var controller in _storyControllers) {
      controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final story = widget.stories[_currentIndex];

    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          // Story Image
          GestureDetector(
            onTapDown: (details) {
              if (details.globalPosition.dx < MediaQuery.of(context).size.width / 2) {
                _goToPreviousStory();
              } else {
                _goToNextStory();
              }
            },
            child: Container(
              width: double.infinity,
              height: double.infinity,
              color: Colors.black,
              child: Image.network(
                story.storyImage,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Center(
                    child: Icon(
                      Icons.image_not_supported,
                      color: Colors.grey.shade600,
                      size: 80,
                    ),
                  );
                },
              ),
            ),
          ),
          // Progress Indicators at top
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: SafeArea(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 8.0),
                child: Row(
                  children: List.generate(
                    widget.stories.length,
                    (index) => Expanded(
                      child: Container(
                        height: 3,
                        margin: const EdgeInsets.symmetric(horizontal: 2),
                        decoration: BoxDecoration(
                          color: index == _currentIndex
                              ? Colors.white
                              : (index < _currentIndex
                                  ? Colors.white.withValues(alpha: 0.5)
                                  : Colors.white.withValues(alpha: 0.3)),
                          borderRadius: BorderRadius.circular(2),
                        ),
                        child: index == _currentIndex
                            ? LinearProgressIndicator(
                                value: _storyControllers[index].value,
                                minHeight: 3,
                                backgroundColor: Colors.white.withValues(alpha: 0.3),
                                valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                              )
                            : const SizedBox(),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
          // User Info Header
          Positioned(
            top: 50,
            left: 0,
            right: 0,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 24,
                    backgroundColor: Colors.grey.shade800,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(24),
                      child: Image.network(
                        story.userAvatar,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return const Icon(
                            Icons.person,
                            color: Colors.white,
                            size: 24,
                          );
                        },
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          story.username,
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                          ),
                        ),
                        Text(
                          story.timestamp,
                          style: TextStyle(
                            color: Colors.grey.shade300,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.close, color: Colors.white),
                    onPressed: () => Navigator.pop(context),
                  ),
                ],
              ),
            ),
          ),
          // Tap areas for navigation
          Row(
            children: [
              // Left tap area (previous story)
              Expanded(
                child: GestureDetector(
                  onTap: _goToPreviousStory,
                  child: Container(
                    color: Colors.transparent,
                  ),
                ),
              ),
              // Right tap area (next story)
              Expanded(
                child: GestureDetector(
                  onTap: _goToNextStory,
                  child: Container(
                    color: Colors.transparent,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}


