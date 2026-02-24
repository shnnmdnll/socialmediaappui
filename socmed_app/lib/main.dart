import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'dart:ui';
import 'package:transparent_image/transparent_image.dart'; // Import the new package

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Social Media App',
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF0F172A),
        primaryColor: const Color(0xFF22D3EE),
        textTheme: const TextTheme(
          bodyMedium: TextStyle(color: Colors.white, fontSize: 14),
          titleLarge: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, letterSpacing: 1.2),
        ),
      ),
      home: const SocialHomePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class SocialHomePage extends StatelessWidget {
  const SocialHomePage({super.key});

  final List<String> _categories = const [
    'All', 'Fashion', 'Travel', 'Foods'
  ];

  final List<Map<String, dynamic>> _pins = const [
    {'userImage': 'https://i.pravatar.cc/150?img=31', 'userName': 'cyber_punk', 'postText': 'Neon city lights.', 'pinImage': 'https://picsum.photos/seed/n1/400/600', 'category': 'Urban'},
    {'userImage': 'https://i.pravatar.cc/150?img=32', 'userName': 'future_bot', 'postText': 'Data is the new oil.', 'pinImage': 'https://picsum.photos/seed/n2/400/400', 'category': 'Tech'},
    {'userImage': 'https://i.pravatar.cc/150?img=33', 'userName': 'glitch_art', 'postText': 'System override.', 'pinImage': 'https://fastly.picsum.photos/id/91/3504/2336.jpg?hmac=tK6z7RReLgUlCuf4flDKeg57o6CUAbgklgLsGL0UowU', 'category': 'Fashion'},
    {'userImage': 'https://i.pravatar.cc/150?img=34', 'userName': 'synth_wave', 'postText': 'Retrowave vibes only.', 'pinImage': 'https://fastly.picsum.photos/id/57/2448/3264.jpg?hmac=ewraXYesC6HuSEAJsg3Q80bXd1GyJTxekI05Xt9YjfQ', 'category': 'Retro'},
    {'userImage': 'https://i.pravatar.cc/150?img=35', 'userName': 'pixel_lord', 'postText': 'New world loading...', 'pinImage': 'https://fastly.picsum.photos/id/43/1280/831.jpg?hmac=glK-rQ0ppFClW-lvjk9FqEWKog07XkOxJf6Xg_cU9LI', 'category': 'Art'},
    {'userImage': 'https://i.pravatar.cc/150?img=35', 'userName': 'pixel_lord', 'postText': 'New world loading...', 'pinImage': 'https://fastly.picsum.photos/id/117/1544/1024.jpg?hmac=xFWtVUv1xkFVVidifC3drKerU_k_za4w28fv5etvxRc', 'category': 'Art'},
    {'userImage': 'https://i.pravatar.cc/150?img=31', 'userName': 'cyber_punk', 'postText': 'Neon city lights.', 'pinImage': 'https://fastly.picsum.photos/id/111/4400/2656.jpg?hmac=leq8lj40D6cqFq5M_NLXkMYtV-30TtOOnzklhjPaAAQ', 'category': 'Urban'},
    {'userImage': 'https://i.pravatar.cc/150?img=31', 'userName': 'cyber_punk', 'postText': 'Neon city lights.', 'pinImage': 'https://fastly.picsum.photos/id/149/3454/2288.jpg?hmac=JoHMBHymDuk59QWHK89nquWAXE4Su1mF07OKdvmpN3g', 'category': 'Urban'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [Color(0xFF0F172A), Color(0xFF1E1B4B), Color(0xFF312E81)],
              ),
            ),
          ),
          SafeArea(
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 15),
                  child: Row(
                    children: const [
                      Text("hkashdjashdj",
                          style: TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.w900,
                              color: Color(0xFF22D3EE))),
                    ],
                  ),
                ),


                _buildCategoryBar(),

                const SizedBox(height: 15),

                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    child: MasonryGridView.count(
                      crossAxisCount: 2,
                      mainAxisSpacing: 12,
                      crossAxisSpacing: 12,
                      itemCount: _pins.length,
                      itemBuilder: (context, index) => _buildGlassPin(_pins[index]),
                    ),
                  ),
                ),
              ],
            ),
          ),
          _buildBottomNav(),
        ],
      ),
    );
  }

  Widget _buildCategoryBar() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        children: _categories.map((cat) {
          bool isSelected = cat == 'Images';
          return Padding(
            padding: const EdgeInsets.only(right: 25),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  cat,
                  style: TextStyle(
                    color: isSelected ? const Color(0xFF22D3EE) : Colors.white60,
                    fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                    fontSize: 15,
                  ),
                ),
                if (isSelected)
                  Container(
                    margin: const EdgeInsets.only(top: 6),
                    height: 2,
                    width: 24,
                    decoration: BoxDecoration(
                      color: const Color(0xFF22D3EE),
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
              ],
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildGlassPin(Map<String, dynamic> pin) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.05),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withOpacity(0.1)),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              SizedBox(
                height: 200,
                width: double.infinity,
                child: FadeInImage.memoryNetwork(
                  placeholder: kTransparentImage,
                  image: pin['pinImage']!,
                  fit: BoxFit.cover,
                  imageErrorBuilder: (context, error, stackTrace) {
                    return const Center(
                      child: Icon(
                        Icons.broken_image,
                        color: Colors.white38,
                        size: 40,
                      ),
                    );
                  },
                ),
              ),
              Positioned(
                top: 10,
                left: 10,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.black.withOpacity(0.6),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    pin['category'].toString().toUpperCase(),
                    style: const TextStyle(fontSize: 9, fontWeight: FontWeight.w800, color: Colors.white70),
                  ),
                ),
              ),
              Positioned(
                top: 10,
                right: 10,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF472B6).withOpacity(0.9),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Text("Save", style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: Colors.white)),
                ),
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(pin['postText']!, style: const TextStyle(fontWeight: FontWeight.w300, fontSize: 13)),
                const SizedBox(height: 10),
                Row(
                  children: [
                    CircleAvatar(radius: 10, backgroundImage: NetworkImage(pin['userImage']!)),
                    const SizedBox(width: 8),
                    Expanded(child: Text(pin['userName']!, style: const TextStyle(fontSize: 11, color: Color(0xFF22D3EE)))),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: const [
                    Icon(Icons.favorite_border, size: 16, color: Color(0xFFF472B6)),
                    Icon(Icons.bubble_chart_outlined, size: 16, color: Colors.white60),
                    Icon(Icons.share_outlined, size: 16, color: Colors.white60),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomNav() {
    return Positioned(
      bottom: 30,
      left: 40,
      right: 40,
      child: IgnorePointer(
        child: ClipRRect(
          borderRadius: BorderRadius.circular(30),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
            child: Container(
              height: 65,
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.08),
                borderRadius: BorderRadius.circular(30),
                border: Border.all(color: Colors.white.withOpacity(0.15)),
              ),
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Icon(Icons.widgets_outlined, color: Color(0xFF22D3EE), size: 28),
                  Icon(Icons.search, color: Colors.white38, size: 28),
                  Icon(Icons.add_box_outlined, color: Colors.white38, size: 28),
                  Icon(Icons.favorite_border, color: Colors.white38, size: 28),
                  Icon(Icons.person_outline, color: Colors.white38, size: 28),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}