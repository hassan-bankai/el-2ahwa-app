import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:qahwa/core/constant/app_spacing.dart';
import 'package:qahwa/feature/auth/app_section/presentation/view_model/cubit/navigation_bar_cubit.dart';

const _bgColor = Color(0xff160F08);
const _activeColor = Color(0xffFFDCBD);
const _inactiveColor = Color(0xff8F8176);

class AppSection extends StatefulWidget {
  const AppSection({super.key});

  @override
  State<AppSection> createState() => _AppSectionState();
}

class _AppSectionState extends State<AppSection> {
  int currentIndex = 0;

  final screens = [
    Container(color: Colors.amber),
    Container(color: Colors.red),
    Container(color: Colors.black),
    Container(color: Colors.purple),
    Container(color: Colors.white),
  ];

  final items = const [
    NavItem(
      label: 'الرئيسية',
      icon: LucideIcons.house,
      activeIcon: Icons.home_filled,
    ),
    NavItem(
      label: 'القهوة',
      icon: LucideIcons.coffee,
      activeIcon: LucideIcons.coffee,
    ),
    NavItem(
      label: 'الألعاب',
      icon: LucideIcons.gamepad2,
      activeIcon: LucideIcons.gamepad2,
    ),
    NavItem(
      label: 'الأصدقاء',
      icon: Icons.people_alt_outlined,
      activeIcon: Icons.people_alt,
    ),
    NavItem(
      label: 'الملف الشخصي',
      icon: Icons.person_outline,
      activeIcon: Icons.person,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<NavigationBarCubit, int>(
      builder: (context, state) {
        return Scaffold(
          extendBody: true,
          body: screens[state],
          bottomNavigationBar: CustomNavBar(
            items: items,
            currentIndex: state,
            onTap: (i) =>
                context.read<NavigationBarCubit>().changeNavigationIndex(i),
          ),
        );
      },
    );
  }
}

class NavItem {
  const NavItem({
    required this.label,
    required this.icon,
    required this.activeIcon,
  });

  final String label;
  final IconData icon;
  final IconData activeIcon;
}

class CustomNavBar extends StatelessWidget {
  const CustomNavBar({
    required this.items,
    required this.currentIndex,
    required this.onTap,
    super.key,
  });

  final List<NavItem> items;
  final int currentIndex;
  final ValueChanged<int> onTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        boxShadow: [
          BoxShadow(
            color: Color(0xFFD4A373),
            blurRadius: 10,
            offset: Offset(0, -3),
          ),
        ],
        color: _bgColor,
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      child: SafeArea(
        child: Directionality(
          textDirection: TextDirection.rtl,
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: List.generate(items.length, (i) {
                return Expanded(
                  child: _NavBarButton(
                    item: items[i],
                    selected: i == currentIndex,
                    onTap: () => onTap(i),
                  ),
                );
              }),
            ),
          ),
        ),
      ),
    );
  }
}

class _NavBarButton extends StatelessWidget {
  const _NavBarButton({
    required this.item,
    required this.selected,
    required this.onTap,
  });

  final NavItem item;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color = selected ? _activeColor : _inactiveColor;

    return InkResponse(
      onTap: onTap,
      highlightShape: BoxShape.rectangle,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(selected ? item.activeIcon : item.icon, color: color, size: 30),
          verticalSpace(4),
          Text(
            item.label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: GoogleFonts.ibmPlexSansArabic(
              color: color,
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
          ),
          verticalSpace(6),
          AnimatedScale(
            scale: selected ? 1 : 0,
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeOut,
            child: const CircleAvatar(radius: 3, backgroundColor: _activeColor),
          ),
        ],
      ),
    );
  }
}
