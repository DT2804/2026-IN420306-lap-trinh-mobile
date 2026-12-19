import 'package:flutter/material.dart';
import 'travel_tabs.dart';
import 'user_form.dart';

class HomeShell extends StatefulWidget {
  const HomeShell({super.key});

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  int _selectedIndex = 0;

  final List<Widget> _pages = const [
    UserForm(),
    TravelTabs(),
    Center(child: Icon(Icons.camera_alt, size: 120)),
  ];

  void _onItemTapped(int index) {
    setState(() => _selectedIndex = index);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Trịnh Phương Duy - 0024415699')),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const UserAccountsDrawerHeader(
              accountName: Text('Trịnh Phương Duy'),
              accountEmail: Text('0024415699@student.dthu.edu.vn'),
              currentAccountPicture: CircleAvatar(
                backgroundImage: AssetImage('assets/images/avatar.jpg'),
              ),
            ),
            _drawerItem(Icons.inbox, 'Hộp thư'),
            _drawerItem(Icons.mail, 'Chính'),
            _drawerItem(Icons.people, 'Mạng xã hội'),
            _drawerItem(Icons.local_offer, 'Khuyến mãi'),
          ],
        ),
      ),
      body: _pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Trang chủ'),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Tìm kiếm'),
          BottomNavigationBarItem(icon: Icon(Icons.camera_alt), label: 'Chụp ảnh'),
        ],
      ),
    );
  }

  Widget _drawerItem(IconData icon, String title) {
    return ListTile(
      leading: Icon(icon),
      title: Text(title),
      onTap: () {
        Navigator.pop(context); // đóng Drawer
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text('Đã chọn: $title')));
      },
    );
  }
}
