import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const MyApp());
}

// ===== Màu sắc dùng chung =====
const Color kBg = Color(0xFFF8F9FB);
const Color kWhite = Colors.white;
const Color kTextDark = Color(0xFF111827);
const Color kTextGrey = Color(0xFF6B7280);
const Color kBorder = Color(0xFFE9ECF1);
const Color kIconBg = Color(0xFFF1F3F6);
const Color kBlue = Color(0xFF1D8CF8);

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Profile',
      theme: ThemeData(scaffoldBackgroundColor: kBg),
      home: const ProfileScreen(),
    );
  }
}

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Nền bên ngoài khung (giống canvas của Figma)
      backgroundColor: const Color(0xFFE6E6E6),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(vertical: 40),
        child: Center(
          // Khung: 390 × Hug (≈1186)
          child: Container(
            width: 390,
            color: kBg,
            padding: const EdgeInsets.fromLTRB(24, 40, 24, 40),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _Header(), // 342 × 48
                SizedBox(height: 24),
                _ProfileInfo(),
                SizedBox(height: 24),
                _StatsCard(), // 342 × 78
                SizedBox(height: 24),
                _AboutMe(),
                SizedBox(height: 24),
                _Skills(), // 342 × 105
                SizedBox(height: 24),
                _FeaturedProjects(),
                SizedBox(height: 24),
                _ContactCard(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ===== Style dùng chung =====
BoxDecoration _cardDecoration({double radius = 16}) => BoxDecoration(
      color: kWhite,
      borderRadius: BorderRadius.circular(radius),
      border: Border.all(color: kBorder),
      boxShadow: const [
        BoxShadow(
          color: Color(0x0A000000),
          blurRadius: 12,
          offset: Offset(0, 4),
        ),
      ],
    );

// Tiêu đề section: "Featured Projects" = 147 × 21
const TextStyle _sectionTitle = TextStyle(
  fontSize: 16,
  height: 21 / 16,
  fontWeight: FontWeight.w700,
  color: kTextDark,
);

// ===== Header: 342 × 48 =====
class _Header extends StatelessWidget {
  const _Header();

  // Nút 48 × 48, icon 20 × 20
  Widget _squareIcon(IconData icon) {
    return Container(
      width: 48,
      height: 48,
      decoration: _cardDecoration(radius: 12),
      child: Icon(icon, size: 20, color: kTextDark),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 48,
      child: Row(
        children: [
          _squareIcon(Icons.chevron_left),
          const Expanded(
            // "Profile" = 58 × 22
            child: Text(
              'Profile',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 18,
                height: 22 / 18,
                fontWeight: FontWeight.w700,
                color: kTextDark,
              ),
            ),
          ),
          _squareIcon(Icons.share),
        ],
      ),
    );
  }
}

// ===== Avatar + tên + chức danh + vị trí =====
class _ProfileInfo extends StatelessWidget {
  const _ProfileInfo();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        children: [
          // Avatar 128 × 128
          SizedBox(
            width: 128,
            height: 128,
            child: Stack(
              children: [
                Container(
                  width: 128,
                  height: 128,
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: kWhite,
                    border:
                        Border.all(color: const Color(0xFFE5E7EB), width: 2),
                  ),
                  child: ClipOval(
                    child: Image.asset(
                      'assets/images/avatar.png',
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                Positioned(
                  right: 4,
                  bottom: 4,
                  child: Container(
                    width: 26,
                    height: 26,
                    decoration: BoxDecoration(
                      color: kBlue,
                      shape: BoxShape.circle,
                      border: Border.all(color: kWhite, width: 3),
                    ),
                    child: const Icon(Icons.check, size: 13, color: kWhite),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          // "Alex Rivers" = 132 × 29
          const Text(
            'Alex Rivers',
            style: TextStyle(
              fontSize: 24,
              height: 29 / 24,
              fontWeight: FontWeight.w700,
              color: kTextDark,
            ),
          ),
          const SizedBox(height: 4),
          const Text(
            'Lead Mobile Engineer',
            style: TextStyle(fontSize: 14, height: 17 / 14, color: kTextGrey),
          ),
          const SizedBox(height: 12),
          // Pill vị trí: 134 × 30
          Container(
            height: 30,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            decoration: BoxDecoration(
              color: kIconBg,
              borderRadius: BorderRadius.circular(15),
            ),
            child: const Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.location_on, size: 14, color: kTextDark),
                SizedBox(width: 6),
                Text(
                  'Tokyo, Japan',
                  style: TextStyle(
                    fontSize: 13,
                    height: 16 / 13,
                    color: kTextDark,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ===== Thống kê: 342 × 78, mỗi ô 99.33 × 43 =====
class _StatsCard extends StatelessWidget {
  const _StatsCard();

  Widget _stat(String value, String label) {
    return Expanded(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // "148" = 33 × 24
          Text(
            value,
            style: const TextStyle(
              fontSize: 20,
              height: 24 / 20,
              fontWeight: FontWeight.w700,
              color: kTextDark,
            ),
          ),
          const SizedBox(height: 4),
          // "Projects" = 47 × 15
          Text(
            label,
            style: const TextStyle(
              fontSize: 12,
              height: 15 / 12,
              color: kTextGrey,
            ),
          ),
        ],
      ),
    );
  }

  // 342 - 2×16 padding - 3×99.33 = 12 → 2 khoảng 6px, mỗi khoảng có vạch 1px
  Widget _divider() => SizedBox(
        width: 6,
        child: Center(
          child: Container(
            width: 1,
            height: 32,
            color: const Color(0xFFE5E7EB),
          ),
        ),
      );

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 78,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: _cardDecoration(),
      child: Row(
        children: [
          _stat('148', 'Projects'),
          _divider(),
          _stat('9 Yrs', 'Experience'),
          _divider(),
          _stat('4.9', 'Rating'),
        ],
      ),
    );
  }
}

// ===== About Me: đoạn văn 342 × 84 (4 dòng × 21) =====
class _AboutMe extends StatelessWidget {
  const _AboutMe();

  @override
  Widget build(BuildContext context) {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('About Me', style: _sectionTitle),
        SizedBox(height: 8),
        Text(
          'Passionate Lead Mobile Engineer specialized in Flutter, Dart, and '
          'building high-performance cross-platform applications. Focused on '
          'elegant architecture, intuitive UX, and design systems.',
          style: TextStyle(fontSize: 14, height: 1.5, color: kTextGrey),
        ),
      ],
    );
  }
}

// ===== Skills & Expertise: 342 × 105 =====
class _Skills extends StatelessWidget {
  const _Skills();

  // Chip cao 32, icon 16 × 16, chữ cao 16
  // Rộng = 12 + 16 + 10 + chữ + 12  (vd: Flutter 92, Dart 78, Clean Arch 120)
  Widget _chip(IconData icon, String label, Color fg, Color bg) {
    return Container(
      height: 32,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: fg.withValues(alpha: 0.15)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: fg),
          const SizedBox(width: 10),
          Text(
            label,
            style: TextStyle(
              fontSize: 13,
              height: 16 / 13,
              fontWeight: FontWeight.w600,
              color: fg,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // 21 (tiêu đề) + 12 + 32 + 8 + 32 = 105
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Skills & Expertise', style: _sectionTitle),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            _chip(Icons.flutter_dash, 'Flutter', const Color(0xFF1D8CF8),
                const Color(0xFFE8F3FF)),
            _chip(Icons.code, 'Dart', const Color(0xFF16A34A),
                const Color(0xFFE8F8EE)),
            _chip(Icons.layers, 'Clean Arch', const Color(0xFFE11D48),
                const Color(0xFFFDECEF)),
            _chip(Icons.design_services, 'UI/UX', const Color(0xFF9333EA),
                const Color(0xFFF4EAFE)),
            _chip(Icons.local_fire_department, 'Firebase',
                const Color(0xFFEA7A0C), const Color(0xFFFEF5E1)),
          ],
        ),
      ],
    );
  }
}

// ===== Featured Projects: 2 thẻ 165 × 145, cách nhau 12 =====
class _FeaturedProjects extends StatelessWidget {
  const _FeaturedProjects();

  // Thẻ 165 × 145 = viền 1 + ảnh 85 + chữ 58 + viền 1
  Widget _projectCard({
    required String image,
    required String title,
    required String subtitle,
  }) {
    const textStyleBase = TextStyle(fontSize: 13, height: 16 / 13);
    return Expanded(
      child: Container(
        height: 145,
        decoration: _cardDecoration(radius: 16),
        clipBehavior: Clip.antiAlias,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Ảnh 163 × 85
            SizedBox(
              height: 85,
              width: double.infinity,
              child: Image.asset(image, fit: BoxFit.cover),
            ),
            // Vùng chữ 163 × 58, chữ rộng 143 (padding ngang 10)
            SizedBox(
              height: 58,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: textStyleBase.copyWith(
                        fontWeight: FontWeight.w700,
                        color: kTextDark,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      subtitle,
                      style: textStyleBase.copyWith(color: kTextGrey),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Featured Projects', style: _sectionTitle),
        const SizedBox(height: 12),
        Row(
          children: [
            _projectCard(
              image: 'assets/images/eshop.png',
              title: 'E-Shop Flutter',
              subtitle: 'Mobile App • 2026',
            ),
            const SizedBox(width: 12),
            _projectCard(
              image: 'assets/images/crypto_vault.png',
              title: 'Crypto Vault',
              subtitle: 'Finance • Clean Arch',
            ),
          ],
        ),
      ],
    );
  }
}

// ===== Contact Information =====
class _ContactCard extends StatelessWidget {
  const _ContactCard();

  // Mỗi dòng: ô icon 34 × 34 (icon 20), cách chữ 14, chữ cao 17, mũi tên 20 × 20
  Widget _row(IconData icon, String text, {bool bold = false}) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: SizedBox(
        height: 34,
        child: Row(
          children: [
            Container(
              width: 34,
              height: 34,
              decoration: BoxDecoration(
                color: kIconBg,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(icon, size: 20, color: kTextDark),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Text(
                text,
                style: TextStyle(
                  fontSize: 14,
                  height: 17 / 14,
                  fontWeight: bold ? FontWeight.w700 : FontWeight.w400,
                  color: kTextDark,
                ),
              ),
            ),
            const SizedBox(
              width: 20,
              height: 20,
              child: Icon(Icons.chevron_right, size: 20, color: kTextGrey),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    const divider = Divider(height: 1, thickness: 1, color: kBorder);
    return Container(
      decoration: _cardDecoration(),
      child: Column(
        children: [
          _row(Icons.alternate_email, 'Contact Information', bold: true),
          divider,
          _row(Icons.mail, 'alex.rivers@email.com'),
          divider,
          _row(Icons.phone, '+81 (90) 1234-5678'),
        ],
      ),
    );
  }
}
