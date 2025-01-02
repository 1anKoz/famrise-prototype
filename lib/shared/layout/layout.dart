import 'package:flutter/material.dart';
import '../../core/constants/fam_rise_color_palette.dart';

class BaseLayout extends StatefulWidget {
  final Widget body;

  const BaseLayout({super.key, required this.body});

  @override
  _BaseLayoutState createState() => _BaseLayoutState();
}

class _BaseLayoutState extends State<BaseLayout> {
  int _selectedNavBarIndex = 0;
  int _selectedAppBarIndex = 0;
  OverlayEntry? _overlayEntry;

  var menuItemList = [];

  void _onItemTapped(int index) {
    setState(() {
      _selectedNavBarIndex = index;
    });
    // Handle navigation to different pages here
  }

  void _showRightPanel(BuildContext context) {
    _overlayEntry = _createOverlayEntry();
    Overlay.of(context)?.insert(_overlayEntry!);
  }

  void _closeOverlayWithDelay() {
    Future.delayed(Duration(milliseconds: 300), () {
      _overlayEntry?.remove();
      _overlayEntry = null;
      setState(() {
        _selectedAppBarIndex = 0;
      });
    });
  }

  OverlayEntry _createOverlayEntry() {
    return OverlayEntry(
      builder: (context) => Stack(
        children: [
          GestureDetector(
            behavior:
                HitTestBehavior.translucent, // Allows taps to pass through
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
              color: Colors.transparent, // Ensure transparency
              shadowColor: FamRiseColorPalette.tealSwatch[100],
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(16),
                bottomLeft: Radius.circular(16),
              ),
              elevation: 4.0,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: FamRiseColorPalette.orangeSwatch[100],
                  border: Border.all(
                    color: FamRiseColorPalette.orangeSwatch[400]!,
                    width: 2.0,
                  ),
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(16),
                    bottomLeft: Radius.circular(16),
                  ),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    ListTile(
                      leading: Icon(
                        Icons.settings,
                        color: _selectedAppBarIndex == 1
                            ? FamRiseColorPalette.tealSwatch[100]
                            : FamRiseColorPalette.tealSwatch[500],
                      ),
                      title: Text(
                        'Settings',
                        style: TextStyle(
                          color: _selectedAppBarIndex == 1
                              ? FamRiseColorPalette.tealSwatch[100]
                              : FamRiseColorPalette.tealSwatch[500],
                        ),
                      ),
                      onTap: () {
                        setState(() {
                          _selectedAppBarIndex = 1;
                        });
                        _closeOverlayWithDelay();
                      },
                    ),
                    ListTile(
                      leading: Icon(
                        Icons.info,
                        color: _selectedAppBarIndex == 2
                            ? FamRiseColorPalette.tealSwatch[100]
                            : FamRiseColorPalette.tealSwatch[500],
                      ),
                      title: Text(
                        'About',
                        style: TextStyle(
                          color: _selectedAppBarIndex == 2
                              ? FamRiseColorPalette.tealSwatch[100]
                              : FamRiseColorPalette.tealSwatch[500],
                        ),
                      ),
                      onTap: () {
                        setState(() {
                          _selectedAppBarIndex = 2;
                        });
                        _closeOverlayWithDelay();
                      },
                    ),
                    ListTile(
                      leading: Icon(
                        Icons.admin_panel_settings,
                        color: _selectedAppBarIndex == 3
                            ? FamRiseColorPalette.tealSwatch[100]
                            : FamRiseColorPalette.tealSwatch[500],
                      ),
                      title: Text(
                        'Admin Panel',
                        style: TextStyle(
                          color: _selectedAppBarIndex == 3
                              ? FamRiseColorPalette.tealSwatch[100]
                              : FamRiseColorPalette.tealSwatch[500],
                        ),
                      ),
                      onTap: () {
                        setState(() {
                          _selectedAppBarIndex = 3;
                        });
                        _closeOverlayWithDelay();
                      },
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: FamRiseColorPalette.orangeSwatch[400],
        title: Text("famrise"),
        actions: [
          IconButton(
            icon: Icon(Icons.menu),
            onPressed: () => _showRightPanel(context),
          ),
        ],
      ),
      body: widget.body,
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        backgroundColor: FamRiseColorPalette.tealSwatch[500],
        selectedItemColor: FamRiseColorPalette.orangeSwatch[400],
        unselectedItemColor: FamRiseColorPalette.orangeSwatch[200],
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
    );
  }
}
