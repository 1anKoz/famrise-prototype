import 'package:flutter/material.dart';
import '../../core/constants/fam_rise_color_palette.dart';
import '../../core/objects/menu-item.dart';

class BaseLayout extends StatefulWidget {
  final Widget body;

  const BaseLayout({super.key, required this.body});

  @override
  _BaseLayoutState createState() => _BaseLayoutState();
}

class _BaseLayoutState extends State<BaseLayout> {
  int _selectedNavBarIndex = 0;
  OverlayEntry? _overlayEntry;

  var menuItems = [
    MenuItem(title: 'Settings', icon: Icons.settings),
    MenuItem(title: 'About', icon: Icons.info),
    MenuItem(title: 'Admin Panel', icon: Icons.admin_panel_settings),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedNavBarIndex = index;
    });
    // Handle navigation to different pages here
  }

  void _showRightPanel(BuildContext context) {
    _overlayEntry = _createOverlayEntry();
    Overlay.of(context).insert(_overlayEntry!);
  }

  void _closeOverlayWithDelay() {
    Future.delayed(Duration(milliseconds: 300), () {
      _overlayEntry?.remove();
      _overlayEntry = null;
    });
  }

  OverlayEntry _createOverlayEntry() {
    return OverlayEntry(
      builder: (context) => Stack(
        children: [
          GestureDetector(
            behavior: HitTestBehavior.translucent,
            onTap: () {
              _overlayEntry?.remove();
              _overlayEntry = null;
            },
            child: Container(
              color: Colors.transparent,
            ),
          ),
          Positioned(
            top: kToolbarHeight + MediaQuery.of(context).padding.top,
            right: 0,
            width: MediaQuery.of(context).size.width * 0.5,
            child: Material(
              shadowColor: Colors.transparent,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(16),
                bottomLeft: Radius.circular(16),
              ),
              elevation: 4.0,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: _buildMenuItems(menuItems),
              ),
            ),
          ),
        ],
      ),
    );
  }

  List<Widget> _buildMenuItems(List<MenuItem> items) {
    return List.generate(items.length, (index) {
      final item = items[index];
      return Container(
        decoration: BoxDecoration(
          color: FamRiseColorPalette.orangeSwatch[100],
          border: Border(
            left: BorderSide(
              color: FamRiseColorPalette.orangeSwatch[400]!,
              width: 2.0,
            ),
            top: index == 0
                ? BorderSide(
                    color: FamRiseColorPalette.orangeSwatch[400]!,
                    width: 2.0,
                  )
                : BorderSide.none,
            bottom: index == items.length - 1
                ? BorderSide(
                    color: FamRiseColorPalette.orangeSwatch[400]!,
                    width: 3.0,
                  )
                : BorderSide(
                    color: FamRiseColorPalette.orangeSwatch[400]!, width: 1.0),
          ),
          borderRadius: BorderRadius.only(
            topLeft: index == 0 ? Radius.circular(16) : Radius.zero,
            bottomLeft:
                index == items.length - 1 ? Radius.circular(16) : Radius.zero,
          ),
        ),
        child: Material(
          color: Colors.transparent,
          borderRadius: BorderRadius.only(
            topLeft: index == 0 ? Radius.circular(16) : Radius.zero,
            bottomLeft:
                index == items.length - 1 ? Radius.circular(16) : Radius.zero,
          ),
          child: InkWell(
            onTap: () {
              _closeOverlayWithDelay();
            },
            highlightColor: FamRiseColorPalette.orangeSwatch[300],
            splashColor: FamRiseColorPalette.orangeSwatch[200],
            borderRadius: BorderRadius.only(
              topLeft: index == 0 ? Radius.circular(16) : Radius.zero,
              bottomLeft:
                  index == items.length - 1 ? Radius.circular(16) : Radius.zero,
            ),
            child: Padding(
              padding: EdgeInsets.symmetric(vertical: 8.0, horizontal: 16.0),
              child: Row(
                children: [
                  Icon(
                    item.icon,
                    color: FamRiseColorPalette.tealSwatch[500],
                  ),
                  SizedBox(width: 16.0),
                  Text(
                    item.title!,
                    style: TextStyle(
                      color: FamRiseColorPalette.tealSwatch[500],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
            bottomLeft: Radius.circular(24.0),
            bottomRight: Radius.circular(24.0),
          ),
        ),
        backgroundColor: FamRiseColorPalette.orangeSwatch[400],
        title: Text("famrise"),
        actions: [
          IconButton(
            icon: Icon(Icons.menu),
            onPressed: () => _showRightPanel(context),
          ),
        ],
      ),
      body: Container(
        color: FamRiseColorPalette.orangeSwatch[100],
        child: Padding(
          padding: const EdgeInsets.only(
            left: 8.0,
            right: 8.0,
          ),
          child: widget.body,
        ),
      ),
      bottomNavigationBar: Theme(
        data: Theme.of(context).copyWith(
          highlightColor: FamRiseColorPalette.tealSwatch[400],
          splashColor: FamRiseColorPalette.tealSwatch[400],
        ),
        child: BottomNavigationBar(
          type: BottomNavigationBarType.fixed,
          backgroundColor: FamRiseColorPalette.tealSwatch[500],
          selectedItemColor: FamRiseColorPalette.orangeSwatch[400],
          unselectedItemColor: FamRiseColorPalette.tealSwatch[200],
          currentIndex: _selectedNavBarIndex,
          onTap: _onItemTapped,
          items: const <BottomNavigationBarItem>[
            BottomNavigationBarItem(
              icon: Icon(Icons.family_restroom),
              label: 'Conversations',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.quiz),
              label: 'Quizes',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.newspaper),
              label: 'Articles',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.more_horiz),
              label: 'More',
            ),
          ],
        ),
      ),
    );
  }
}
