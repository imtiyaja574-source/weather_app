import 'package:flutter/material.dart';
import 'api_service.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String memeUrl = '';
  String topText = '';
  String bottomText = '';

  @override
  void initState() {
    super.initState();
    fetchMeme();
  }

  Future<void> fetchMeme() async {
    final meme = await ApiService.getRandomMeme();
    setState(() {
      memeUrl = meme['url'];
      topText = meme['topText'];
      bottomText = meme['bottomText'];
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.deepPurple.shade100,
      appBar: AppBar(
        title: const Text('Random Meme Generator'),
        centerTitle: true,
        backgroundColor: Colors.deepPurple,
      ),
      body: memeUrl.isEmpty
          ? const Center(child: CircularProgressIndicator())
          : Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Stack(
                  alignment: Alignment.center,
                  children: [
                    Image.network(
                      memeUrl,
                      height: 300,
                      fit: BoxFit.cover,
                    ),
                    Positioned(
                      top: 20,
                      child: Text(
                        topText,
                        style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                          shadows: [Shadow(blurRadius: 4, color: Colors.black)],
                        ),
                      ),
                    ),
                    Positioned(
                      bottom: 20,
                      child: Text(
                        bottomText,
                        style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                          shadows: [Shadow(blurRadius: 4, color: Colors.black)],
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                ElevatedButton.icon(
                  onPressed: fetchMeme,
                  icon: const Icon(Icons.casino),
                  label: const Text('NEW MEME!'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.pinkAccent,
                    padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
                    textStyle: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
    );
  }
}
