import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import '../../../core/theme/app_theme.dart';
import '../logic/encadrant_bloc.dart';
import '../logic/encadrant_event.dart';
import '../widgets/accueil/accueil_tab.dart';
import '../widgets/mes_stagiaires/stagiaires_tab.dart';
import '../widgets/chat/messages_tab.dart';
import '../widgets/taches/taches_tab.dart';
import '../widgets/profile/profil_tab.dart';

@RoutePage()
class EncadrantHomePage extends StatefulWidget {
  const EncadrantHomePage({super.key});

  @override
  State<EncadrantHomePage> createState() => _EncadrantHomePageState();
}

class _EncadrantHomePageState extends State<EncadrantHomePage> {
  int _index = 0;
  String _nomComplet = '';

  @override
  void initState() {
    super.initState();
    _loadNom();
    context.read<EncadrantBloc>()
      ..add(EncadrantDashboardRequested())
      ..add(EncadrantStagiairesRequested());
  }

  Future<void> _loadNom() async {
    final storage = const FlutterSecureStorage();
    final nom = await storage.read(key: 'nom') ?? '';
    final prenom = await storage.read(key: 'prenom') ?? '';
    if (mounted) setState(() => _nomComplet = '$nom $prenom'.trim());
  }

  String get _prenom {
    final p = _nomComplet.trim().split(' ');
    return p.isNotEmpty ? p.first : _nomComplet;
  }

  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(
        const SystemUiOverlayStyle(
          statusBarColor: Colors.transparent,
          statusBarIconBrightness: Brightness.dark,
        ));
    return Scaffold(
      backgroundColor: AppTheme.background,
      body: IndexedStack(
        index: _index,
        children: [
          AccueilTab(
              prenom: _prenom,
              onProfilTap: () => setState(() => _index = 4)),
          const StagiairesTab(),
          const TachesTab(),
          const MessagesTab(),
          ProfilTab(nomComplet: _nomComplet),
        ],
      ),
      bottomNavigationBar: _bottomNav(),
    );
  }

  Widget _bottomNav() {
    return Container(
      decoration: BoxDecoration(
        color: AppTheme.surface,
        boxShadow: AppTheme.shadowMD,
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(0, 8, 0, 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _navItem(0, Icons.home_outlined, Icons.home_rounded, 'Accueil'),
              _navItem(1, Icons.people_outline_rounded, Icons.people_rounded, 'Stagiaires'),
              _navItem(2, Icons.checklist_outlined, Icons.checklist_rounded, 'Tâches'),
              _navItem(3, Icons.chat_bubble_outline_rounded, Icons.chat_bubble_rounded, 'Messages'),
              _navItem(4, Icons.person_outline_rounded, Icons.person_rounded, 'Profil'),
            ],
          ),
        ),
      ),
    );
  }

  Widget _navItem(int i, IconData icon, IconData active, String lbl) {
    final sel = _index == i;
    return GestureDetector(
      onTap: () => setState(() => _index = i),
      behavior: HitTestBehavior.opaque,
      child: Column(mainAxisSize: MainAxisSize.min, children: [
        AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          width: 40,
          height: 32,
          decoration: BoxDecoration(
            color: sel ? AppTheme.primarySoft : Colors.transparent,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(
            sel ? active : icon,
            color: sel ? AppTheme.primary : AppTheme.textLight,
            size: 22,
          ),
        ),
        const SizedBox(height: 3),
        Text(lbl,
            style: TextStyle(
                fontFamily: 'Poppins',
                fontSize: 10,
                fontWeight: sel ? FontWeight.w700 : FontWeight.w500,
                color: sel ? AppTheme.dark : AppTheme.textLight)),
      ]),
    );
  }
}