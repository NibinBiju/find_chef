import 'package:find_chef/features/dashboard/presentation/home_page.dart';
import 'package:flutter/material.dart';

class BottomNavigationWidget extends StatefulWidget {
  const BottomNavigationWidget({super.key});

  @override
  State<BottomNavigationWidget> createState() => _BottomNavigationWidgetState();
}

class _BottomNavigationWidgetState extends State<BottomNavigationWidget> {
  int currentIndex = 0;

  final pages = [
    HomePage(),
    Center(child: Text("Search")),
    Center(child: Text("Favorites")),
    Center(child: Text("Profile")),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      body: pages[currentIndex],
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(8.0),
        child: CustomBottomNav(
          currentIndex: currentIndex,
          onTap: (index) {
            setState(() {
              currentIndex = index;
            });
          },
        ),
      ),
    );
  }
}

class CustomBottomNav extends StatefulWidget {
  final int currentIndex;
  final Function(int) onTap;

  const CustomBottomNav({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  State<CustomBottomNav> createState() => _CustomBottomNavState();
}

class _CustomBottomNavState extends State<CustomBottomNav> {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 70,
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.symmetric(horizontal: 20),
      decoration: BoxDecoration(
        color: const Color.fromARGB(80, 223, 223, 223),
        borderRadius: BorderRadius.circular(35),
        boxShadow: [
          // BoxShadow(
          //   color: Colors.black.withValues(alpha: 0.2),
          //   blurRadius: 10,
          //   offset: const Offset(0, 5),
          // ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _buildItem(Icons.home, 0),
          _buildItem(Icons.search, 1),
          _buildItem(Icons.favorite, 2),
          _buildItem(Icons.person, 3),
        ],
      ),
    );
  }

  Widget _buildItem(IconData icon, int index) {
    final isSelected = widget.currentIndex == index;

    return GestureDetector(
      onTap: () {
        widget.onTap(index);
      },
      child: AnimatedContainer(
        duration: Duration(milliseconds: 600),
        curve: Curves.easeInOut,
        width: isSelected ? 120 : 60,
        height: 60,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(40),
          color: Theme.of(context).primaryColor,
        ),
        child: Center(child: Icon(icon)),
      ),
    );

    // GestureDetector(
    //   onTap: () => onTap(index),
    //   child: AnimatedContainer(
    //     duration: const Duration(milliseconds: 300),
    //     padding: const EdgeInsets.all(12),
    //     decoration: BoxDecoration(
    //       color: isSelected ? Colors.blue : Colors.transparent,
    //       shape: BoxShape.circle,
    //     ),
    //     child: Icon(icon, color: isSelected ? Colors.white : Colors.grey),
    //   ),
    // );
  }
}
