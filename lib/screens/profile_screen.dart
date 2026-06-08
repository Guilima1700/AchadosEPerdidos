import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:me_pdm/app_state.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final appState = AppStateScope.of(context);
    final favorites = appState.items.where((item) => item.isFavorite).length;
    final resolved = appState.items.where((item) => item.isResolved).length;
    final user = appState.currentUser;
    final authUser = FirebaseAuth.instance.currentUser;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Perfil',
          style: TextStyle(fontWeight: FontWeight.w800),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: ListView(
          children: [
            Container(
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(28),
                border: Border.all(color: const Color(0xFFE5E7EB)),
              ),
              child: Column(
                children: [
                  Container(
                    width: 92,
                    height: 92,
                    decoration: BoxDecoration(
                      color: const Color(0xFFCCFBF1),
                      borderRadius: BorderRadius.circular(28),
                    ),
                    child: const Icon(
                      Icons.person_rounded,
                      size: 46,
                      color: Color(0xFF0F766E),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    user.name,
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.w800,
                      color: Color(0xFF0F172A),
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    authUser?.email ?? user.email,
                    style: const TextStyle(color: Color(0xFF64748B)),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    user.role,
                    style: const TextStyle(color: Color(0xFF64748B)),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),
            Row(
              children: [
                Expanded(
                  child: _ProfileInfoCard(
                    label: 'Publicações',
                    value:
                        '${appState.items.where((item) => item.registeredBy == user.name).length}',
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _ProfileInfoCard(
                    label: 'Favoritos',
                    value: '$favorites',
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: _ProfileInfoCard(
                    label: 'Resolvidos',
                    value: '$resolved',
                  ),
                ),
                const SizedBox(width: 12),
                const Expanded(
                  child: _ProfileInfoCard(
                    label: 'Status',
                    value: 'Ativo',
                  ),
                ),
              ],
            ),
            const SizedBox(height: 22),
            _ActionTile(
              icon: Icons.category_outlined,
              title: 'Cadastrar categoria',
              onTap: () {
                Navigator.pushNamed(context, '/register-category');
              },
            ),
            const SizedBox(height: 12),
            _ActionTile(
              icon: Icons.add_box_outlined,
              title: 'Cadastrar item encontrado',
              onTap: () {
                Navigator.pushNamed(context, '/register-found');
              },
            ),
            const SizedBox(height: 12),
            _ActionTile(
              icon: Icons.report_problem_outlined,
              title: 'Cadastrar item perdido',
              onTap: () {
                Navigator.pushNamed(context, '/register-lost');
              },
            ),
            const SizedBox(height: 12),
            _ActionTile(
              icon: Icons.person_add_alt_rounded,
              title: 'Criar outra conta',
              onTap: () {
                Navigator.pushNamed(context, '/register-user');
              },
            ),
            const SizedBox(height: 12),
            _ActionTile(
              icon: Icons.logout_rounded,
              title: 'Sair',
              onTap: () async {
                await FirebaseAuth.instance.signOut();
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _ProfileInfoCard extends StatelessWidget {
  final String label;
  final String value;

  const _ProfileInfoCard({
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFFE5E7EB)),
      ),
      child: Column(
        children: [
          Text(
            value,
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w800,
              color: Color(0xFF0F172A),
            ),
          ),
          const SizedBox(height: 6),
          Text(
            label,
            style: const TextStyle(
              color: Color(0xFF64748B),
            ),
          ),
        ],
      ),
    );
  }
}

class _ActionTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final VoidCallback onTap;

  const _ActionTile({
    required this.icon,
    required this.title,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      tileColor: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
        side: const BorderSide(color: Color(0xFFE5E7EB)),
      ),
      leading: Icon(icon),
      title: Text(title),
      trailing: const Icon(Icons.chevron_right_rounded),
      onTap: onTap,
    );
  }
}