import 'package:flutter/material.dart';

class PlusPage extends StatefulWidget {
  const PlusPage({Key? key}) : super(key: key);

  @override
  State<PlusPage> createState() => _PlusPageState();
}

class _PlusPageState extends State<PlusPage> {
  int _hoveredIndex = -1;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        elevation: 0,
        leading: MouseRegion(
          onEnter: (_) => setState(() => _hoveredIndex = -1),
          onExit: (_) => setState(() => _hoveredIndex = -2),
          child: IconButton(
            icon: Icon(
              Icons.arrow_back,
              color: _hoveredIndex == -1 ? Colors.red : Colors.white,
            ),
            onPressed: () => Navigator.pop(context),
          ),
        ),
        title: const Text(
          'Create',
          style: TextStyle(
            color: Colors.white,
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            MouseRegion(
              onEnter: (_) => setState(() => _hoveredIndex = 0),
              onExit: (_) => setState(() => _hoveredIndex = -1),
              child: GestureDetector(
                onTap: () {},
                child: Container(
                  width: 200,
                  height: 200,
                  decoration: BoxDecoration(
                    color: _hoveredIndex == 0 ? Colors.grey.shade700 : Colors.grey.shade900,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: _hoveredIndex == 0 ? Colors.red : Colors.grey.shade700,
                      width: 2,
                    ),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.image,
                        size: 60,
                        color: _hoveredIndex == 0 ? Colors.red : Colors.white,
                      ),
                      const SizedBox(height: 16),
                      Text(
                        'New Post',
                        style: TextStyle(
                          color: _hoveredIndex == 0 ? Colors.red : Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 32),
            MouseRegion(
              onEnter: (_) => setState(() => _hoveredIndex = 1),
              onExit: (_) => setState(() => _hoveredIndex = -1),
              child: GestureDetector(
                onTap: () {},
                child: Container(
                  width: 200,
                  height: 200,
                  decoration: BoxDecoration(
                    color: _hoveredIndex == 1 ? Colors.grey.shade700 : Colors.grey.shade900,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: _hoveredIndex == 1 ? Colors.red : Colors.grey.shade700,
                      width: 2,
                    ),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.video_library,
                        size: 60,
                        color: _hoveredIndex == 1 ? Colors.red : Colors.white,
                      ),
                      const SizedBox(height: 16),
                      Text(
                        'New Story',
                        style: TextStyle(
                          color: _hoveredIndex == 1 ? Colors.red : Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

