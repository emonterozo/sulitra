import 'package:material_ui/material_ui.dart';
import 'package:sulitra/app_state.dart';

import '../widgets/curved_tab_bar.dart';
import 'account/account_screen.dart';
import 'play/play_screen.dart';
import 'stores/stores_screen.dart';

class HomeShell extends StatelessWidget {
  const HomeShell({super.key});

  @override
  Widget build(BuildContext context) {
    final state = AppStateScope.of(context);

    return Scaffold(
      extendBody: true,
      resizeToAvoidBottomInset: false,
      body: IndexedStack(
        index: state.tab.index,
        sizing: StackFit.expand,
        children: const [PlayScreen(), StoresScreen(), AccountScreen()],
      ),
      bottomNavigationBar: CurvedTabBar(selected: state.tab, onSelected: state.selectTab),
    );
  }
}
