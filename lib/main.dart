import 'package:flutter/material.dart';
import 'package:flutter_pos_app/home.dart';
import 'package:flutter_pos_app/events.dart';
import 'package:flutter_pos_app/menu.dart';
import 'package:flutter_pos_app/history.dart';
import 'package:flutter_pos_app/settings.dart';
import 'package:flutter_pos_app/pages/login_page.dart';
import 'package:flutter_pos_app/providers/auth_provider.dart';
import 'package:flutter_pos_app/services/excel_service.dart';
import 'package:flutter_pos_app/utils/responsive.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:responsive_framework/responsive_framework.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

void main() {
  runApp(
    const ProviderScope(
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(1440, 1024),
      minTextAdapt: true,
      splitScreenMode: true,
      child: const MainPage(),
      builder: (context, child) {
        return MaterialApp(
          title: 'POS Food',
          theme: ThemeData(
            primarySwatch: Colors.deepOrange,
            brightness: Brightness.light,
            scaffoldBackgroundColor: Colors.white,
          ),
          debugShowCheckedModeBanner: false,
          home: child,
          builder: (context, widget) {
            return ResponsiveBreakpoints.builder(
              breakpoints: const [
                Breakpoint(start: 0, end: 360, name: MOBILE),
                Breakpoint(start: 361, end: 600, name: 'LARGE_MOBILE'),
                Breakpoint(start: 601, end: 1024, name: TABLET),
                Breakpoint(start: 1025, end: 1440, name: DESKTOP),
                Breakpoint(start: 1441, end: double.infinity, name: '4K'),
              ],
              child: widget ?? const SizedBox.shrink(),
            );
          },
        );
      },
    );
  }
}

class MainPage extends ConsumerStatefulWidget {
  const MainPage({Key? key}) : super(key: key);

  @override
  ConsumerState<MainPage> createState() => _MainPageState();
}

class _MainPageState extends ConsumerState<MainPage> {
  String pageActive = 'Home';

  @override
  void initState() {
    super.initState();
    // Initialize Excel file on app startup
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ExcelService.initExcelFile().then((_) {
        ExcelService.initializeDefaultData();
      });
    });
  }

  _pageView() {
    switch (pageActive) {
      case 'Home':
        return const HomePage();
      case 'Menu':
        return const MenuPage();
      case 'History':
        return const HistoryPage();
      case 'Events':
        return const EventsPage();
      case 'Settings':
        return const SettingsPage();

      default:
        return const HomePage();
    }
  }

  _setPage(String page) {
    setState(() {
      pageActive = page;
    });
  }

  @override
  Widget build(BuildContext context) {
    final isAuthenticated = ref.watch(isAuthenticatedProvider);

    // Show login page if not authenticated
    if (!isAuthenticated) {
      return const LoginPage();
    }

    final isMobile = Responsive.isMobile(context);
    final isTablet = Responsive.isTablet(context);
    final padding = Responsive.getPadding(context);
    final topSpacing = Responsive.scaleHeight(24);
    final borderRadius = BorderRadius.only(
      topLeft: Radius.circular(Responsive.scaleRadius(12)),
      topRight: Radius.circular(Responsive.scaleRadius(12)),
    );

    // Responsive sidebar width based on screen size
    final screenWidth = Responsive.getWidth(context);
    final sidebarWidth = screenWidth >= 1920
        ? Responsive.scaleWidth(100)
        : screenWidth >= 1440
            ? Responsive.scaleWidth(90)
            : Responsive.scaleWidth(80);

    return Scaffold(
      backgroundColor: Colors.grey[100],
      drawer: isTablet ? _drawerMenu() : null,
      body: isMobile
          ? Container(
              margin: EdgeInsets.only(top: padding),
              padding: EdgeInsets.all(padding),
              decoration: BoxDecoration(
                borderRadius: borderRadius,
                color: Colors.white,
              ),
              child: _pageView(),
            )
          : Row(
              children: [
                if (!isTablet)
                  Container(
                    width: sidebarWidth,
                    padding: EdgeInsets.only(
                        top: topSpacing, right: padding, left: padding),
                    height: MediaQuery.of(context).size.height,
                    child: _sideMenu(),
                  ),
                Expanded(
                  child: Container(
                    margin: EdgeInsets.only(top: topSpacing, right: padding),
                    padding: EdgeInsets.all(padding),
                    decoration: BoxDecoration(
                      borderRadius: borderRadius,
                      color: Colors.white,
                    ),
                    child: _pageView(),
                  ),
                ),
              ],
            ),
      bottomNavigationBar: isMobile ? _bottomNavBar() : null,
      appBar: isTablet
          ? AppBar(
              backgroundColor: Colors.deepOrange,
              foregroundColor: Colors.white,
              title: const Text('POS Food'),
              elevation: 0,
            )
          : null,
    );
  }

  Widget _drawerMenu() {
    return Drawer(
      child: Column(
        children: [
          DrawerHeader(
            decoration: BoxDecoration(
              color: Colors.deepOrange,
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.fastfood,
                    color: Colors.white, size: Responsive.scaleWidth(48)),
                SizedBox(height: Responsive.scaleHeight(10)),
                Text(
                  'POSFood',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: Responsive.getFontSize(context, 24),
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView(
              padding: EdgeInsets.zero,
              children: [
                _drawerItem('Home', Icons.rocket_sharp),
                _drawerItem('Menu', Icons.format_list_bulleted_rounded),
                _drawerItem('History', Icons.history_toggle_off_rounded),
                _drawerItem('Events', Icons.event_outlined),
                _drawerItem('Settings', Icons.settings_outlined),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _drawerItem(String menu, IconData icon) {
    return ListTile(
      contentPadding: Responsive.scaledSymmetric(horizontal: 16, vertical: 4),
      leading: Icon(icon, size: Responsive.scaleWidth(22)),
      title: Text(
        menu,
        style: TextStyle(fontSize: Responsive.getFontSize(context, 16)),
      ),
      selected: pageActive == menu,
      selectedTileColor: Colors.deepOrange.withOpacity(0.1),
      onTap: () {
        Navigator.pop(context);
        _setPage(menu);
      },
    );
  }

  Widget _sideMenu() {
    return Column(children: [
      _logo(context),
      SizedBox(height: Responsive.scaleHeight(20)),
      Expanded(
        child: ListView(
          children: [
            _itemMenu(
              menu: 'Home',
              icon: Icons.rocket_sharp,
            ),
            _itemMenu(
              menu: 'Menu',
              icon: Icons.format_list_bulleted_rounded,
            ),
            _itemMenu(
              menu: 'History',
              icon: Icons.history_toggle_off_rounded,
            ),
            _itemMenu(
              menu: 'Events',
              icon: Icons.event_outlined,
            ),
            _itemMenu(
              menu: 'Settings',
              icon: Icons.settings_outlined,
            ),
          ],
        ),
      ),
    ]);
  }

  Widget _logo(BuildContext context) {
    return Column(
      children: [
        Container(
          padding: Responsive.scaledPaddingAll(8),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(Responsive.scaleRadius(20)),
            color: Colors.deepOrangeAccent,
          ),
          child: Icon(
            Icons.fastfood,
            color: Colors.white,
            size: Responsive.scaleWidth(14),
          ),
        ),
        SizedBox(height: Responsive.scaleHeight(10)),
        Text(
          'POSFood',
          style: TextStyle(
            color: Colors.black87,
            fontSize: Responsive.getFontSize(context, 8),
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }

  Widget _itemMenu({required String menu, required IconData icon}) {
    return Padding(
      padding: Responsive.scaledSymmetric(vertical: 9),
      child: GestureDetector(
        onTap: () => _setPage(menu),
        child: MouseRegion(
            cursor: SystemMouseCursors.click,
            child: AnimatedContainer(
              padding: Responsive.scaledSymmetric(vertical: 12, horizontal: 4),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(Responsive.scaleRadius(8)),
                color: pageActive == menu
                    ? Colors.deepOrangeAccent
                    : Colors.transparent,
              ),
              duration: const Duration(milliseconds: 300),
              curve: Curves.slowMiddle,
              child: SizedBox(
                width: double.infinity,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      icon,
                      color: pageActive == menu ? Colors.white : Colors.black87,
                      size: Responsive.scaleWidth(20),
                    ),
                    SizedBox(height: Responsive.scaleHeight(5)),
                    Text(
                      menu,
                      textAlign: TextAlign.center,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color:
                            pageActive == menu ? Colors.white : Colors.black87,
                        fontSize: Responsive.getFontSize(context, 10),
                        fontWeight: FontWeight.w500,
                        height: 1.2,
                      ),
                    ),
                  ],
                ),
              ),
            )),
      ),
    );
  }

  Widget _bottomNavBar() {
    return BottomNavigationBar(
      currentIndex: _getCurrentIndex(),
      onTap: (index) {
        final pages = ['Home', 'Menu', 'History', 'Events', 'Settings'];
        _setPage(pages[index]);
      },
      type: BottomNavigationBarType.fixed,
      selectedItemColor: Colors.deepOrange,
      unselectedItemColor: Colors.grey,
      items: const [
        BottomNavigationBarItem(
          icon: Icon(Icons.rocket_sharp),
          label: 'Home',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.format_list_bulleted_rounded),
          label: 'Menu',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.history_toggle_off_rounded),
          label: 'History',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.event_outlined),
          label: 'Events',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.settings_outlined),
          label: 'Settings',
        ),
      ],
    );
  }

  int _getCurrentIndex() {
    switch (pageActive) {
      case 'Home':
        return 0;
      case 'Menu':
        return 1;
      case 'History':
        return 2;
      case 'Events':
        return 3;
      case 'Settings':
        return 4;
      default:
        return 0;
    }
  }
}
