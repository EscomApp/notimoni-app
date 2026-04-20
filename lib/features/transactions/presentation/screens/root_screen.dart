import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:notimoni/core/theme/app_colors.dart';
import 'package:notimoni/features/categories/presentation/screens/categories_screen.dart';
import 'package:notimoni/features/transactions/presentation/screens/home_screen.dart';
import 'package:notimoni/features/transactions/presentation/screens/planned_transactions_screen.dart';
import 'package:notimoni/features/transactions/presentation/screens/transactions_screen.dart';
import 'package:notimoni/features/transactions/presentation/widgets/fancy_button.dart';
import 'package:notimoni/features/transactions/presentation/widgets/gradient_icon.dart';
import 'package:notimoni/features/transactions/presentation/widgets/header_home.dart';
import 'package:notimoni/features/transactions/presentation/widgets/sidebar.dart';
import 'package:shared_preferences/shared_preferences.dart';


class RootScreen extends StatefulWidget {
  const RootScreen({super.key});

  @override
  State<RootScreen> createState() => _RootScreenState();
}

class _RootScreenState extends State<RootScreen> {
  int index = 0;
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();


    @override
  void initState() {
    super.initState();
    loadTab();
  }

  Future<void> loadTab() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      index = int.parse(prefs.getString("active_tab") ?? '0') ;
    });
  }

  Future<void> setTab(int value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString("active_tab", value.toString());

    setState(() {
      index = value;
    });
  }

    Widget buildIcon({
    required int name,
    required IconData icon,
    required IconData iconClic,
  }) {
    final isActive = index == name;

    if (isActive) {
      return GradientIcon(icon: iconClic, size: 27 , colors: [Colors.lightBlue , Colors.lightBlue.shade200]);
    }

    return Icon(icon, size: 27, color: Colors.grey);
  }
  

  @override
  Widget build(BuildContext context) {
    final pages = const [
      HomeScreen(),
      TransactionsScreen(),
      CategoriesScreen(),
      PlannedTransactionsScreen(),
      
    ];

    return Scaffold(
      key: _scaffoldKey,
      appBar : AppBar(
        backgroundColor:AppColors.action,
        title: HeaderHome(
          username:'Orlando Djama',
          onMenuPressed: () {
            print("Clic sur profil");
        _scaffoldKey.currentState?.openDrawer();
      },
          ),
        actions: [],
        centerTitle: false,
        automaticallyImplyLeading: false,
        ) ,
      drawer: Drawer(
          elevation: 16,
          child: SidebarWidget(),
          backgroundColor:AppColors.action
        ),
      body: pages[index],
      // floatingActionButton: FloatingActionButton(
      //   onPressed: () => Navigator.of(
      //     context,
      //   ).push(MaterialPageRoute(builder: (_) => const AddTransactionScreen())),
      //   child: const Icon(Icons.add),
      // ),
      bottomNavigationBar:Container(
        // height: 200,
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.15),
              blurRadius: 20,
              offset: Offset(0, 70), // 👈 ombre vers le haut
            ),
          ],
        ),
      
        child: FancyBottomBar(
            items: [

                BottomBarItem(
              icon: GestureDetector(
                onTap: () => setTab(0),
                child: buildIcon(name: 0, icon: Iconsax.home , iconClic : Iconsax.home_15),
              ),
              onTap: () => setTab(0),
            ),
            BottomBarItem(
              icon: GestureDetector(
                onTap: () => setTab(1),
                child: buildIcon(name: 1, icon: Iconsax.menu_board , iconClic : Iconsax.menu_board5),
              ),
              onTap: () => setTab(1),
            ),
            BottomBarItem(
              icon: GestureDetector(
                onTap: () => setTab(2),
                child: buildIcon(name: 2, icon: Iconsax.setting , iconClic : Iconsax.setting_2),
              ),
              onTap: () => setTab(2),
            ),
            BottomBarItem(
              icon: GestureDetector(
                onTap: () => setTab(3),
                child: buildIcon(name: 3, icon: Iconsax.graph , iconClic : Iconsax.graph5),
              ),
              onTap: () => setTab(3),
            ),
            ],
            fab: FabConfig(
              icon: Icon(Iconsax.microphone5,size:25, color: Colors.white),
              onTap: () {},
            ),
          )

        )
      //  NavigationBar(
      //   selectedIndex: index,
      //   onDestinationSelected: (value) => setState(() => index = value),
      //   destinations: const [
      //     NavigationDestination(
      //       icon: Icon(Icons.home_outlined),
      //       label: 'Accueil',
      //     ),
      //     NavigationDestination(
      //       icon: Icon(Icons.swap_horiz),
      //       label: 'Transactions',
      //     ),
      //     NavigationDestination(icon: Icon(Icons.schedule), label: 'Planifie'),
      //     NavigationDestination(
      //       icon: Icon(Icons.category_outlined),
      //       label: 'Categories',
      //     ),
      //   ],
      // )
      ,
    );
  }
}
