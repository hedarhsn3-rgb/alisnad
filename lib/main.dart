import 'dart:async';
import 'dart:ui';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

void main() => runApp(const AlisnadApp());

const bg = Color(0xFF161518);
const panel = Color(0xFF201F24);
const panel2 = Color(0xFF29282D);
const red = Color(0xFFDA1628);
const muted = Color(0xFF9B999F);

class AlisnadApp extends StatelessWidget {
  const AlisnadApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'الإسناد',
        theme: ThemeData(
          brightness: Brightness.dark,
          scaffoldBackgroundColor: bg,
          colorScheme: const ColorScheme.dark(primary: red, surface: panel),
          textTheme: GoogleFonts.cairoTextTheme(ThemeData.dark().textTheme),
          useMaterial3: true,
        ),
        home: const Shell(),
      );
}

class Shell extends StatefulWidget {
  const Shell({super.key});

  @override
  State<Shell> createState() => _ShellState();
}

class _ShellState extends State<Shell> {
  int tab = 0;

  final pages = const [
    HomePage(),
    CatalogPage(),
    ComparePage(),
    ServicesPage(),
    AccountPage()
  ];

  @override
  Widget build(BuildContext context) => Scaffold(
        body: IndexedStack(index: tab, children: pages),
        bottomNavigationBar: Container(
          decoration: const BoxDecoration(
            color: Color(0xFF1D1C20),
            border: Border(top: BorderSide(color: Color(0xFF343238))),
          ),
          child: SafeArea(
            top: false,
            child: SizedBox(
              height: 66,
              child: Row(
                children: [
                  _nav(0, Icons.home_rounded, 'الرئيسية'),
                  _nav(1, Icons.grid_view_rounded, 'المتجر'),
                  _nav(2, Icons.compare_arrows_rounded, 'المقارنة'),
                  _nav(3, Icons.build_circle_outlined, 'الخدمات'),
                  _nav(4, Icons.person_outline_rounded, 'حسابي'),
                ],
              ),
            ),
          ),
        ),
      );

  Widget _nav(int i, IconData icon, String label) => Expanded(
        child: InkWell(
          onTap: () => setState(() => tab = i),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 220),
            curve: Curves.easeOut,
            padding: const EdgeInsets.only(top: 8),
            decoration: BoxDecoration(
              border: Border(
                top: BorderSide(
                  color: tab == i ? red : Colors.transparent,
                  width: 2.5,
                ),
              ),
            ),
            child: Column(
              children: [
                Icon(icon, size: 22, color: tab == i ? red : muted),
                const SizedBox(height: 3),
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 10,
                    color: tab == i ? Colors.white : muted,
                    fontWeight:
                        tab == i ? FontWeight.w700 : FontWeight.w400,
                  ),
                ),
              ],
            ),
          ),
        ),
      );
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final controller = PageController(viewportFraction: .91);
  int banner = 0;
  Timer? timer;

  final banners = const [
    (
      'موبايلات أصلية\nوصيانة موثوقة',
      'اكتشف أحدث الأجهزة والعروض من الإسناد',
      'https://images.unsplash.com/photo-1592750475338-74b7b21085ab?w=1200'
    ),
    (
      'عالمك التقني\nيبدأ من هنا',
      'اختيارات مميزة لأحدث الهواتف الذكية',
      'https://images.unsplash.com/photo-1511707171634-5f897ff02aa9?w=1200'
    ),
    (
      'بدّل جهازك\nواستفاد أكثر',
      'خدمات الاستبدال والصيانة في مكان واحد',
      'https://images.unsplash.com/photo-1512499617640-c74ae3a79d37?w=1200'
    ),
  ];

  @override
  void initState() {
    super.initState();
    timer = Timer.periodic(const Duration(seconds: 5), (_) {
      if (!mounted) return;
      banner = (banner + 1) % banners.length;
      controller.animateToPage(
        banner,
        duration: const Duration(milliseconds: 650),
        curve: Curves.easeInOutCubic,
      );
      setState(() {});
    });
  }

  @override
  void dispose() {
    timer?.cancel();
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => CustomScrollView(
        slivers: [
          SliverToBoxAdapter(child: _top()),
          SliverToBoxAdapter(child: _hero()),
          SliverToBoxAdapter(child: _stats()),
          SliverToBoxAdapter(child: _categories()),
          SliverToBoxAdapter(
              child: _sectionTitle('عروض الإسناد', 'شاهد كل العروض')),
          SliverToBoxAdapter(child: _offer()),
          SliverToBoxAdapter(
              child: _sectionTitle('الأكثر مبيعاً', 'عرض الكل')),
          SliverToBoxAdapter(child: _products(context)),
          SliverToBoxAdapter(child: _sectionTitle('خدماتنا', '')),
          SliverToBoxAdapter(child: _serviceTiles()),
          const SliverToBoxAdapter(child: SizedBox(height: 24)),
        ],
      );

  Widget _top() => Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 7),
            color: red,
            child: const Text(
              'ضمان حقيقي  •  توصيل لجميع المحافظات  •  خدمة ما بعد البيع',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 10, fontWeight: FontWeight.w700),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 13, 16, 12),
            child: Row(
              children: [
                Container(
                  width: 42,
                  height: 42,
                  decoration: BoxDecoration(
                    color: red,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(Icons.bolt_rounded,
                      color: Colors.white, size: 28),
                ),
                const SizedBox(width: 10),
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('الإسناد',
                          style: TextStyle(
                              fontSize: 21,
                              fontWeight: FontWeight.w900,
                              height: 1)),
                      Text('ALISNAD',
                          style: TextStyle(
                              fontSize: 9,
                              letterSpacing: 2.2,
                              color: muted,
                              fontWeight: FontWeight.bold)),
                    ],
                  ),
                ),
                _roundIcon(Icons.search, () {}),
                const SizedBox(width: 8),
                _roundIcon(Icons.shopping_bag_outlined,
                    () => _toast(context, 'السلة التجريبية فارغة')),
                const SizedBox(width: 8),
                _roundIcon(Icons.menu_rounded, () => _showMenu(context)),
              ],
            ),
          ),
        ],
      );

  Widget _hero() => Padding(
        padding: const EdgeInsets.fromLTRB(14, 3, 14, 0),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(18),
          child: SizedBox(
            height: 218,
            child: Stack(
              fit: StackFit.expand,
              children: [
                CachedNetworkImage(
                  imageUrl:
                      'https://images.unsplash.com/photo-1598327105666-5b89351aff97?w=1200',
                  fit: BoxFit.cover,
                  errorWidget: (_, __, ___) => Container(color: panel2),
                ),
                Container(
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.centerRight,
                      end: Alignment.centerLeft,
                      colors: [
                        Color(0xEE111014),
                        Color(0x99111014),
                        Color(0x11111014)
                      ],
                    ),
                  ),
                ),
                Positioned(
                  right: 18,
                  top: 24,
                  bottom: 20,
                  width: MediaQuery.of(context).size.width * .55,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text(
                        'موبايلات أصلية\nوصيانة موثوقة',
                        textAlign: TextAlign.right,
                        style: TextStyle(
                            fontSize: 25,
                            height: 1.35,
                            fontWeight: FontWeight.w900),
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        'كل احتياجاتك التقنية بمكان واحد',
                        style:
                            TextStyle(color: Color(0xFFD4D1D6), fontSize: 11),
                      ),
                      const SizedBox(height: 14),
                      FilledButton(
                        onPressed: () =>
                            _toast(context, 'قريباً: تصفح المنتجات'),
                        style: FilledButton.styleFrom(
                          backgroundColor: red,
                          padding: const EdgeInsets.symmetric(
                              horizontal: 18, vertical: 9),
                        ),
                        child: const Text('تسوق الآن',
                            style: TextStyle(
                                fontSize: 11, fontWeight: FontWeight.bold)),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      );

  Widget _stats() => Padding(
        padding: const EdgeInsets.fromLTRB(14, 15, 14, 5),
        child: Row(
          children: const [
            _Stat(value: '+20', label: 'عام خبرة'),
            _Stat(value: '2734+', label: 'جهاز شهرياً'),
            _Stat(value: '+150', label: 'موظف'),
          ],
        ),
      );

  Widget _categories() {
    final items = [
      ('هواتف', Icons.phone_android),
      ('تابلت', Icons.tablet_android),
      ('ساعات', Icons.watch),
      ('سماعات', Icons.headphones),
      ('اكسسوارات', Icons.devices_other),
      ('صيانة', Icons.build),
    ];

    return Padding(
      padding: const EdgeInsets.only(top: 16),
      child: SizedBox(
        height: 91,
        child: ListView.separated(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 14),
          itemCount: items.length,
          separatorBuilder: (_, __) => const SizedBox(width: 12),
          itemBuilder: (_, i) => SizedBox(
            width: 66,
            child: Column(
              children: [
                Container(
                  width: 55,
                  height: 55,
                  decoration: BoxDecoration(
                    color: panel,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: panel2),
                  ),
                  child: Icon(items[i].$2,
                      color: i == 0 ? red : Colors.white70, size: 24),
                ),
                const SizedBox(height: 6),
                Text(items[i].$1,
                    style:
                        const TextStyle(fontSize: 10, color: Colors.white70)),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _sectionTitle(String title, String action) => Padding(
        padding: const EdgeInsets.fromLTRB(16, 23, 16, 12),
        child: Row(
          children: [
            Container(
              width: 3,
              height: 20,
              decoration: BoxDecoration(
                  color: red, borderRadius: BorderRadius.circular(5)),
            ),
            const SizedBox(width: 8),
            Expanded(
                child: Text(title,
                    style: const TextStyle(
                        fontSize: 17, fontWeight: FontWeight.w900))),
            if (action.isNotEmpty)
              Text(action,
                  style: const TextStyle(
                      fontSize: 10,
                      color: red,
                      fontWeight: FontWeight.bold)),
          ],
        ),
      );

  Widget _offer() => SizedBox(
        height: 158,
        child: PageView.builder(
          controller: controller,
          itemCount: banners.length,
          onPageChanged: (i) => setState(() => banner = i),
          itemBuilder: (_, i) => Padding(
            padding: const EdgeInsets.only(right: 9),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Stack(
                fit: StackFit.expand,
                children: [
                  CachedNetworkImage(
                    imageUrl: banners[i].$3,
                    fit: BoxFit.cover,
                    errorWidget: (_, __, ___) => Container(color: panel2),
                  ),
                  Container(
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.centerRight,
                        end: Alignment.centerLeft,
                        colors: [Color(0xE8100F12), Color(0x22100F12)],
                      ),
                    ),
                  ),
                  Positioned(
                    right: 17,
                    top: 20,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(banners[i].$1,
                            style: const TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.w900,
                                height: 1.3)),
                        const SizedBox(height: 6),
                        Text(banners[i].$2,
                            style: const TextStyle(
                                fontSize: 10, color: Colors.white70)),
                        const SizedBox(height: 12),
                        const Text('اكتشف المزيد  ←',
                            style: TextStyle(
                                fontSize: 10,
                                color: Color(0xFFFF6977),
                                fontWeight: FontWeight.bold)),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      );

  Widget _products(BuildContext context) {
    final products = [
      (
        'Samsung Galaxy S25 Ultra',
        '1,499,000 د.ع',
        'https://images.unsplash.com/photo-1707230040736-5d4b8e4f6b13?w=600'
      ),
      (
        'iPhone 16 Pro Max',
        '1,850,000 د.ع',
        'https://images.unsplash.com/photo-1695048133142-1a20484d2569?w=600'
      ),
      (
        'Tecno Camon Series',
        '349,000 د.ع',
        'https://images.unsplash.com/photo-1598327105666-5b89351aff97?w=600'
      ),
    ];

    return SizedBox(
      height: 250,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 14),
        itemCount: products.length,
        separatorBuilder: (_, __) => const SizedBox(width: 11),
        itemBuilder: (_, i) => Container(
          width: 158,
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: panel,
            borderRadius: BorderRadius.circular(15),
            border: Border.all(color: panel2),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Stack(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: SizedBox(
                        width: double.infinity,
                        child: CachedNetworkImage(
                          imageUrl: products[i].$3,
                          fit: BoxFit.cover,
                          errorWidget: (_, __, ___) => Container(
                            color: panel2,
                            child: const Icon(Icons.phone_android,
                                size: 42, color: muted),
                          ),
                        ),
                      ),
                    ),
                    Positioned(
                      top: 7,
                      right: 7,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 7, vertical: 4),
                        decoration: BoxDecoration(
                            color: red,
                            borderRadius: BorderRadius.circular(5)),
                        child: const Text('الأكثر طلباً',
                            style: TextStyle(
                                fontSize: 8, fontWeight: FontWeight.bold)),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 9),
              Text(products[i].$1,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                      fontSize: 11, fontWeight: FontWeight.bold)),
              const SizedBox(height: 5),
              Text(products[i].$2,
                  style: const TextStyle(
                      fontSize: 11,
                      color: Color(0xFFFF6674),
                      fontWeight: FontWeight.w900)),
              const SizedBox(height: 7),
              Row(
                children: [
                  const Icon(Icons.star,
                      color: Color(0xFFFFB547), size: 12),
                  const Text(' 4.8',
                      style: TextStyle(fontSize: 9, color: muted)),
                  const Spacer(),
                  InkWell(
                    onTap: () =>
                        _toast(context, 'أضيف إلى السلة التجريبية'),
                    child: const Icon(Icons.add_shopping_cart,
                        color: red, size: 19),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _serviceTiles() => Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14),
        child: Row(
          children: [
            _serviceCard(
                Icons.handshake_outlined, 'استبدال الأجهزة', 'بدّل جهازك بسهولة'),
            const SizedBox(width: 10),
            _serviceCard(Icons.build_outlined, 'مركز الصيانة', 'خدمات معتمدة'),
          ],
        ),
      );

  Widget _serviceCard(IconData icon, String title, String sub) => Expanded(
        child: Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: panel,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: panel2),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(icon, color: red, size: 25),
              const SizedBox(height: 9),
              Text(title,
                  style: const TextStyle(
                      fontSize: 12, fontWeight: FontWeight.bold)),
              Text(sub,
                  style: const TextStyle(fontSize: 9, color: muted)),
            ],
          ),
        ),
      );
}

class _Stat extends StatelessWidget {
  final String value;
  final String label;

  const _Stat({required this.value, required this.label});

  @override
  Widget build(BuildContext context) => Expanded(
        child: Container(
          margin: const EdgeInsets.symmetric(horizontal: 4),
          padding: const EdgeInsets.symmetric(vertical: 11),
          decoration: BoxDecoration(
              color: panel, borderRadius: BorderRadius.circular(12)),
          child: Column(
            children: [
              Text(value,
                  style: const TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w900,
                      color: Colors.white)),
              Text(label,
                  style: const TextStyle(fontSize: 9, color: muted)),
            ],
          ),
        ),
      );
}

Widget _roundIcon(IconData icon, VoidCallback tap) => InkWell(
      onTap: tap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        width: 38,
        height: 38,
        decoration: BoxDecoration(
            color: panel,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: panel2)),
        child: Icon(icon, size: 19, color: Colors.white70),
      ),
    );

void _toast(BuildContext c, String s) => ScaffoldMessenger.of(c).showSnackBar(
      SnackBar(
        content: Text(s),
        backgroundColor: panel2,
        behavior: SnackBarBehavior.floating,
      ),
    );

void _showMenu(BuildContext context) => showGeneralDialog(
      context: context,
      barrierDismissible: true,
      barrierLabel: 'menu',
      barrierColor: Colors.black54,
      transitionDuration: const Duration(milliseconds: 280),
      pageBuilder: (_, __, ___) => const SizedBox.shrink(),
      transitionBuilder: (context, animation, secondary, child) {
        final curved =
            CurvedAnimation(parent: animation, curve: Curves.easeOutCubic);

        return Stack(
          children: [
            BackdropFilter(
              filter: ImageFilter.blur(
                  sigmaX: 5 * animation.value,
                  sigmaY: 5 * animation.value),
              child: Container(
                  color: Colors.black.withOpacity(.28 * animation.value)),
            ),
            SlideTransition(
              position: Tween<Offset>(
                      begin: const Offset(1, 0), end: Offset.zero)
                  .animate(curved),
              child: Align(
                alignment: Alignment.centerRight,
                child: Material(
                  color: panel,
                  child: SizedBox(
                    width: MediaQuery.of(context).size.width * .78,
                    height: double.infinity,
                    child: SafeArea(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Padding(
                            padding: const EdgeInsets.all(20),
                            child: Row(
                              children: [
                                const Icon(Icons.bolt,
                                    color: red, size: 30),
                                const SizedBox(width: 8),
                                const Text('الإسناد',
                                    style: TextStyle(
                                        fontSize: 22,
                                        fontWeight: FontWeight.w900)),
                                const Spacer(),
                                IconButton(
                                  onPressed: () => Navigator.pop(context),
                                  icon: const Icon(Icons.close),
                                ),
                              ],
                            ),
                          ),
                          const Divider(color: panel2),
                          for (final item in [
                            'الرئيسية',
                            'المتجر',
                            'المقارنة',
                            'الصيانة',
                            'الاستبدال',
                            'الفروع',
                            'اتصل بنا'
                          ])
                            ListTile(
                              title: Text(item,
                                  style: const TextStyle(fontSize: 13)),
                              trailing: const Icon(Icons.chevron_left,
                                  color: muted),
                              onTap: () => Navigator.pop(context),
                            ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );

class CatalogPage extends StatefulWidget {
  const CatalogPage({super.key});

  @override
  State<CatalogPage> createState() => _CatalogPageState();
}

class _CatalogPageState extends State<CatalogPage> {
  String query = '';
  String category = 'الكل';

  @override
  Widget build(BuildContext context) => SafeArea(
        child: Column(
          children: [
            _pageHeader('المتجر', 'اكتشف أحدث الأجهزة'),
            Padding(
              padding: const EdgeInsets.all(14),
              child: TextField(
                onChanged: (v) => setState(() => query = v),
                textAlign: TextAlign.right,
                decoration: InputDecoration(
                  hintText: 'ابحث عن جهاز أو ماركة',
                  prefixIcon: const Icon(Icons.search),
                  filled: true,
                  fillColor: panel,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(13),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
            ),
            SizedBox(
              height: 40,
              child: ListView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 14),
                children: ['الكل', 'هواتف', 'تابلت', 'ساعات', 'سماعات', 'اكسسوارات']
                    .map(
                      (x) => Padding(
                        padding: const EdgeInsets.only(left: 7),
                        child: ChoiceChip(
                          label: Text(x),
                          selected: category == x,
                          onSelected: (_) => setState(() => category = x),
                          selectedColor: red,
                          backgroundColor: panel,
                          labelStyle: const TextStyle(fontSize: 11),
                        ),
                      ),
                    )
                    .toList(),
              ),
            ),
            Expanded(
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.inventory_2_outlined,
                        size: 55, color: muted),
                    const SizedBox(height: 12),
                    const Text('قائمة المنتجات التجريبية',
                        style: TextStyle(fontWeight: FontWeight.bold)),
                    const SizedBox(height: 5),
                    const Text(
                      'يمكن ربط الكتالوج ببيانات الموقع لاحقاً',
                      style: TextStyle(fontSize: 11, color: muted),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      );
}

class ComparePage extends StatelessWidget {
  const ComparePage({super.key});

  @override
  Widget build(BuildContext context) => SafeArea(
        child: Column(
          children: [
            _pageHeader('مقارنة الأجهزة', 'اختر الأجهزة التي تريد مقارنتها'),
            const Spacer(),
            const Icon(Icons.compare_arrows_rounded, size: 60, color: muted),
            const SizedBox(height: 12),
            const Text('ابدأ بإضافة جهاز للمقارنة'),
            const SizedBox(height: 30),
            const Spacer(),
          ],
        ),
      );
}

class ServicesPage extends StatelessWidget {
  const ServicesPage({super.key});

  @override
  Widget build(BuildContext context) => SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            _pageHeader('خدمات الإسناد', 'الصيانة والاستبدال'),
            const SizedBox(height: 18),
            _serviceRow(
                Icons.build_circle_outlined, 'مركز الصيانة', 'احجز فحصاً لجهازك'),
            _serviceRow(
                Icons.swap_horiz, 'استبدال الأجهزة', 'قيّم جهازك القديم'),
            _serviceRow(
                Icons.location_on_outlined, 'فروعنا', 'اعثر على أقرب فرع'),
          ],
        ),
      );
}

class AccountPage extends StatelessWidget {
  const AccountPage({super.key});

  @override
  Widget build(BuildContext context) => SafeArea(
        child: Column(
          children: [
            _pageHeader('حسابي', 'إدارة حسابك'),
            const Spacer(),
            const Icon(Icons.person_outline, size: 60, color: muted),
            const SizedBox(height: 12),
            const Text('سجل الدخول لمتابعة طلباتك'),
            const Spacer(),
          ],
        ),
      );
}

Widget _pageHeader(String title, String sub) => Padding(
      padding: const EdgeInsets.fromLTRB(16, 20, 16, 6),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: const TextStyle(
                        fontSize: 22, fontWeight: FontWeight.w900)),
                Text(sub,
                    style: const TextStyle(fontSize: 10, color: muted)),
              ],
            ),
          ),
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
                color: panel, borderRadius: BorderRadius.circular(12)),
            child: const Icon(Icons.bolt, color: red),
          ),
        ],
      ),
    );

Widget _serviceRow(IconData icon, String title, String sub) => Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: panel,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: panel2),
      ),
      child: Row(
        children: [
          Icon(icon, color: red, size: 27),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: const TextStyle(fontWeight: FontWeight.bold)),
                Text(sub,
                    style: const TextStyle(fontSize: 10, color: muted)),
              ],
            ),
          ),
          const Icon(Icons.chevron_left, color: muted),
        ],
      ),
    );
