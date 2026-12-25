import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

void main() => runApp(const AlisnadApp());

const ink = Color(0xFF17212B);
const gold = Color(0xFFC99B45);
const paper = Color(0xFFF6F7F8);

class Product {
  final String name, brand, category;
  final int price;
  final IconData icon;
  const Product(this.name, this.brand, this.category, this.price, this.icon);
}

const products = <Product>[
  Product('باور بنك هوكو J 146', 'HOCO', 'اكسسوارات', 15000, Icons.battery_charging_full),
  Product('نوكيا 3210', 'Nokia', 'أجهزة الموبايل', 81250, Icons.phone_android),
  Product('سماعة بلوتوث N8', 'Acefast', 'صوتيات', 25000, Icons.headphones),
  Product('شاحن واتش', 'عام', 'اكسسوارات', 12000, Icons.watch),
  Product('إضاءة LED YM C19', 'عام', 'اكسسوارات', 45000, Icons.lightbulb_outline),
  Product('سبيكر 8802 QL', 'عام', 'صوتيات', 90000, Icons.speaker),
  Product('شاومي 17T برو 512GB', 'Xiaomi', 'أجهزة الموبايل', 1065000, Icons.smartphone),
  Product('Galaxy S26 Ultra', 'Samsung', 'أجهزة الموبايل', 1650000, Icons.phone_iphone),
  Product('Redmi Pad 2', 'Xiaomi', 'أجهزة لوحية', 275000, Icons.tablet_android),
  Product('Honor Watch X 5i', 'Honor', 'ساعات', 71000, Icons.watch),
  Product('كيبل شحن سامسونك 1.8 متر', 'Samsung', 'اكسسوارات', 12000, Icons.cable),
  Product('سبيكر 8808', 'عام', 'صوتيات', 165000, Icons.speaker_group),
];

class AlisnadApp extends StatelessWidget {
  const AlisnadApp({super.key});
  @override
  Widget build(BuildContext context) {
    final base = ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: paper,
      colorScheme: ColorScheme.fromSeed(seedColor: ink, primary: ink, secondary: gold),
      textTheme: GoogleFonts.cairoTextTheme(),
      appBarTheme: const AppBarTheme(backgroundColor: Colors.white, foregroundColor: ink, elevation: 0),
    );
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'الإسناد',
      theme: base,
      home: const MainShell(),
    );
  }
}

class MainShell extends StatefulWidget {
  const MainShell({super.key});
  @override
  State<MainShell> createState() => _MainShellState();
}
class _MainShellState extends State<MainShell> {
  int tab = 0;
  final List<Product> cart = [];
  void add(Product p) {
    setState(() => cart.add(p));
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text('تمت إضافة ${p.name} إلى السلة التجريبية'),
      behavior: SnackBarBehavior.floating,
      duration: const Duration(seconds: 2),
    ));
  }
  @override
  Widget build(BuildContext context) {
    final pages = [
      HomePage(onShop: () => setState(() => tab = 1), onAdd: add, onOpen: (p) => Navigator.push(context, MaterialPageRoute(builder: (_) => ProductPage(product: p, onAdd: () => add(p))))),
      StorePage(onAdd: add, onOpen: (p) => Navigator.push(context, MaterialPageRoute(builder: (_) => ProductPage(product: p, onAdd: () => add(p))))),
      ComparePage(),
      ServicePage(),
      CartPage(cart: cart, onRemove: (i) => setState(() => cart.removeAt(i))),
    ];
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        body: SafeArea(child: IndexedStack(index: tab, children: pages)),
        bottomNavigationBar: NavigationBar(
          selectedIndex: tab,
          onDestinationSelected: (v) => setState(() => tab = v),
          backgroundColor: Colors.white,
          indicatorColor: gold.withOpacity(.18),
          destinations: [
            const NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home), label: 'الرئيسية'),
            const NavigationDestination(icon: Icon(Icons.storefront_outlined), selectedIcon: Icon(Icons.storefront), label: 'المتجر'),
            const NavigationDestination(icon: Icon(Icons.compare_arrows), label: 'المقارنة'),
            const NavigationDestination(icon: Icon(Icons.build_outlined), label: 'الصيانة'),
            NavigationDestination(icon: Badge(label: Text('${cart.length}'), isLabelVisible: cart.isNotEmpty, child: const Icon(Icons.shopping_bag_outlined)), label: 'السلة'),
          ],
        ),
      ),
    );
  }
}

class BrandHeader extends StatelessWidget {
  const BrandHeader({super.key, this.showSearch = false, this.onSearch});
  final bool showSearch;
  final VoidCallback? onSearch;
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.fromLTRB(18, 12, 18, 14),
    child: Row(children: [
      Container(width: 46, height: 46, decoration: BoxDecoration(color: ink, borderRadius: BorderRadius.circular(14)), child: const Icon(Icons.shopping_bag_outlined, color: gold, size: 25)),
      const SizedBox(width: 10),
      const Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text('شركة الإسناد', style: TextStyle(fontWeight: FontWeight.w900, fontSize: 18, color: ink)),
        Text('لتجارة الهاتف النقال', style: TextStyle(fontSize: 11, color: Colors.black54)),
      ])),
      if (showSearch) IconButton(onPressed: onSearch, icon: const Icon(Icons.search, color: ink)),
      IconButton(onPressed: () {}, icon: const Icon(Icons.headset_mic_outlined, color: ink)),
    ]),
  );
}

class HomePage extends StatelessWidget {
  const HomePage({super.key, required this.onShop, required this.onAdd, required this.onOpen});
  final VoidCallback onShop;
  final void Function(Product) onAdd;
  final void Function(Product) onOpen;
  @override
  Widget build(BuildContext context) => CustomScrollView(
    slivers: [
      SliverToBoxAdapter(child: BrandHeader(showSearch: true, onSearch: onShop)),
      SliverToBoxAdapter(child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Container(
          padding: const EdgeInsets.all(22),
          decoration: BoxDecoration(
            gradient: const LinearGradient(begin: Alignment.topRight, end: Alignment.bottomLeft, colors: [ink, Color(0xFF344451)]),
            borderRadius: BorderRadius.circular(24),
          ),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Container(padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 5), decoration: BoxDecoration(color: gold.withOpacity(.2), borderRadius: BorderRadius.circular(20)), child: const Text('منذ 2004', style: TextStyle(color: gold, fontWeight: FontWeight.bold))),
            const SizedBox(height: 17),
            const Text('موبايلات أصلية\\nوصيانة موثوقة', style: TextStyle(fontSize: 28, height: 1.45, fontWeight: FontWeight.w900, color: Colors.white)),
            const SizedBox(height: 8),
            const Text('وجهتك الأولى للموبايلات الذكية والصيانة', style: TextStyle(color: Colors.white70, fontSize: 13)),
            const SizedBox(height: 20),
            FilledButton.icon(onPressed: onShop, icon: const Icon(Icons.arrow_back), label: const Text('تسوق الآن'), style: FilledButton.styleFrom(backgroundColor: gold, foregroundColor: ink)),
          ]),
        ),
      )),
      SliverToBoxAdapter(child: Padding(padding: const EdgeInsets.fromLTRB(18, 24, 18, 12), child: Row(children: [const Expanded(child: Text('تسوق حسب الفئة', style: TextStyle(fontSize: 19, fontWeight: FontWeight.w900))), TextButton(onPressed: onShop, child: const Text('عرض الكل'))]))),
      SliverToBoxAdapter(child: SizedBox(height: 112, child: ListView(scrollDirection: Axis.horizontal, padding: const EdgeInsets.symmetric(horizontal: 14), children: const [
        CategoryTile('موبايلات', Icons.phone_android), CategoryTile('أجهزة لوحية', Icons.tablet_android), CategoryTile('ساعات', Icons.watch), CategoryTile('صوتيات', Icons.headphones), CategoryTile('اكسسوارات', Icons.cable), CategoryTile('مستعمل', Icons.devices),
      ]))),
      SliverToBoxAdapter(child: SectionTitle(title: 'الأكثر مبيعاً', action: onShop)),
      SliverPadding(padding: const EdgeInsets.symmetric(horizontal: 14), sliver: SliverGrid(
        delegate: SliverChildBuilderDelegate((c, i) => ProductCard(product: products[i], onAdd: () => onAdd(products[i]), onTap: () => onOpen(products[i])), childCount: 6),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, childAspectRatio: .76, crossAxisSpacing: 12, mainAxisSpacing: 12),
      )),
      SliverToBoxAdapter(child: Padding(padding: const EdgeInsets.all(16), child: Container(padding: const EdgeInsets.all(20), decoration: BoxDecoration(color: const Color(0xFFFFF8E9), borderRadius: BorderRadius.circular(20)), child: const Row(children: [Icon(Icons.build_circle_outlined, color: gold, size: 34), SizedBox(width: 12), Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text('مركز صيانة معتمد', style: TextStyle(fontWeight: FontWeight.w900, fontSize: 16)), Text('خدمات صيانة ومتابعة تجريبية داخل التطبيق', style: TextStyle(fontSize: 12, color: Colors.black54))]))])))),
      SliverToBoxAdapter(child: SectionTitle(title: 'وصل حديثاً', action: onShop)),
      SliverPadding(padding: const EdgeInsets.fromLTRB(14, 0, 14, 24), sliver: SliverGrid(delegate: SliverChildBuilderDelegate((c, i) => ProductCard(product: products[i + 6], onAdd: () => onAdd(products[i + 6]), onTap: () => onOpen(products[i + 6])), childCount: 6), gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, childAspectRatio: .76, crossAxisSpacing: 12, mainAxisSpacing: 12))),
    ],
  );
}

class CategoryTile extends StatelessWidget {
  const CategoryTile(this.name, this.icon, {super.key});
  final String name; final IconData icon;
  @override
  Widget build(BuildContext context) => Container(width: 92, margin: const EdgeInsets.symmetric(horizontal: 5), padding: const EdgeInsets.all(10), decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(17), border: Border.all(color: const Color(0xFFE9ECEF))), child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [Icon(icon, color: gold, size: 27), const SizedBox(height: 7), Text(name, textAlign: TextAlign.center, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 11))]));
}
class SectionTitle extends StatelessWidget {
  const SectionTitle({super.key, required this.title, required this.action});
  final String title; final VoidCallback action;
  @override
  Widget build(BuildContext context) => Padding(padding: const EdgeInsets.fromLTRB(18, 23, 18, 12), child: Row(children: [Expanded(child: Text(title, style: const TextStyle(fontSize: 19, fontWeight: FontWeight.w900))), TextButton(onPressed: action, child: const Text('عرض الكل'))]));
}

class ProductCard extends StatelessWidget {
  const ProductCard({super.key, required this.product, required this.onAdd, required this.onTap});
  final Product product; final VoidCallback onAdd, onTap;
  @override
  Widget build(BuildContext context) => Material(
    color: Colors.white, borderRadius: BorderRadius.circular(18),
    child: InkWell(borderRadius: BorderRadius.circular(18), onTap: onTap, child: Padding(padding: const EdgeInsets.all(11), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Expanded(child: Center(child: Container(width: 88, height: 88, decoration: BoxDecoration(color: paper, borderRadius: BorderRadius.circular(22)), child: Icon(product.icon, size: 48, color: ink)))),
      Text(product.brand, style: const TextStyle(color: Colors.black45, fontSize: 10)),
      const SizedBox(height: 3),
      Text(product.name, maxLines: 2, overflow: TextOverflow.ellipsis, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 12)),
      const SizedBox(height: 5),
      Text('${product.price.toString()} د.ع', style: const TextStyle(color: ink, fontWeight: FontWeight.w900, fontSize: 13)),
      const SizedBox(height: 7),
      SizedBox(width: double.infinity, height: 34, child: FilledButton(onPressed: onAdd, style: FilledButton.styleFrom(backgroundColor: ink, foregroundColor: Colors.white, padding: EdgeInsets.zero), child: const Text('أضف للسلة', style: TextStyle(fontSize: 11)))),
    ]))),
  );
}

class StorePage extends StatefulWidget {
  const StorePage({super.key, required this.onAdd, required this.onOpen});
  final void Function(Product) onAdd; final void Function(Product) onOpen;
  @override State<StorePage> createState() => _StorePageState();
}
class _StorePageState extends State<StorePage> {
  String query = '', category = 'الكل';
  final controller = TextEditingController();
  final categories = ['الكل','أجهزة الموبايل','أجهزة لوحية','اكسسوارات','صوتيات','ساعات'];
  @override void dispose(){controller.dispose();super.dispose();}
  @override Widget build(BuildContext context) {
    final shown = products.where((p) => (category == 'الكل' || p.category == category) && ('${p.name} ${p.brand}'.toLowerCase().contains(query.toLowerCase()))).toList();
    return Column(children: [
      const BrandHeader(),
      Padding(padding: const EdgeInsets.symmetric(horizontal: 16), child: TextField(controller: controller, onChanged: (v)=>setState(()=>query=v), decoration: InputDecoration(hintText: 'ابحث بالاسم أو الماركة أو الموديل', prefixIcon: const Icon(Icons.search), filled: true, fillColor: Colors.white, border: OutlineInputBorder(borderRadius: BorderRadius.circular(15), borderSide: BorderSide.none)))),
      const SizedBox(height: 10),
      SizedBox(height: 42, child: ListView(scrollDirection: Axis.horizontal, padding: const EdgeInsets.symmetric(horizontal: 12), children: categories.map((c)=>Padding(padding: const EdgeInsets.symmetric(horizontal: 4), child: ChoiceChip(label: Text(c), selected: category==c, onSelected: (_)=>setState(()=>category=c), selectedColor: gold.withOpacity(.25)))).toList())),
      Padding(padding: const EdgeInsets.all(16), child: Row(children: [const Expanded(child: Text('كتالوج المنتجات', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w900))), Text('${shown.length} منتج', style: const TextStyle(color: Colors.black54))])),
      Expanded(child: shown.isEmpty ? const Center(child: Text('ماكو منتجات مطابقة للبحث')) : GridView.builder(padding: const EdgeInsets.fromLTRB(14,0,14,20), itemCount: shown.length, gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, childAspectRatio: .76, crossAxisSpacing: 12, mainAxisSpacing: 12), itemBuilder: (_,i)=>ProductCard(product: shown[i], onAdd: ()=>widget.onAdd(shown[i]), onTap: ()=>widget.onOpen(shown[i])))),
    ]);
  }
}

class ProductPage extends StatelessWidget {
  const ProductPage({super.key, required this.product, required this.onAdd});
  final Product product; final VoidCallback onAdd;
  @override Widget build(BuildContext context) => Directionality(textDirection: TextDirection.rtl, child: Scaffold(appBar: AppBar(title: const Text('تفاصيل المنتج')), body: Padding(padding: const EdgeInsets.all(20), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
    Expanded(child: Center(child: Container(width: 220, height: 220, decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(30)), child: Icon(product.icon, size: 110, color: ink)))),
    Text(product.brand, style: const TextStyle(color: Colors.black45)),
    const SizedBox(height: 8), Text(product.name, style: const TextStyle(fontSize: 23, fontWeight: FontWeight.w900)),
    const SizedBox(height: 12), Text('${product.price} د.ع', style: const TextStyle(fontSize: 21, color: gold, fontWeight: FontWeight.w900)),
    const SizedBox(height: 10), const Text('هذه بيانات تجريبية للعرض فقط وليست مخزوناً أو سعراً مباشراً من الشركة.', style: TextStyle(color: Colors.black54)),
    const SizedBox(height: 20), SizedBox(width: double.infinity, child: FilledButton.icon(onPressed: onAdd, icon: const Icon(Icons.add_shopping_cart), label: const Text('أضف للسلة التجريبية'))),
  ]))));
}

class CartPage extends StatelessWidget {
  const CartPage({super.key, required this.cart, required this.onRemove});
  final List<Product> cart; final void Function(int) onRemove;
  @override Widget build(BuildContext context) => Column(children: [
    const BrandHeader(),
    const Padding(padding: EdgeInsets.all(16), child: Align(alignment: Alignment.centerRight, child: Text('السلة التجريبية', style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900)))),
    if(cart.isEmpty) const Expanded(child: Center(child: Column(mainAxisSize: MainAxisSize.min, children: [Icon(Icons.shopping_bag_outlined, size: 60, color: Colors.black26), SizedBox(height: 12), Text('السلة فارغة')]))),
    if(cart.isNotEmpty) Expanded(child: ListView.builder(itemCount: cart.length, itemBuilder: (_,i)=>Card(color: Colors.white, margin: const EdgeInsets.symmetric(horizontal: 14, vertical: 5), child: ListTile(leading: Icon(cart[i].icon, color: gold), title: Text(cart[i].name), subtitle: Text('${cart[i].price} د.ع'), trailing: IconButton(onPressed: ()=>onRemove(i), icon: const Icon(Icons.delete_outline)))))),
    if(cart.isNotEmpty) Padding(padding: const EdgeInsets.all(18), child: Container(width: double.infinity, padding: const EdgeInsets.all(14), decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(15)), child: const Text('لا توجد عملية دفع أو طلب حقيقي في هذه النسخة.', textAlign: TextAlign.center, style: TextStyle(fontWeight: FontWeight.bold)))),
  ]);
}

class ComparePage extends StatefulWidget { @override State<ComparePage> createState()=>_ComparePageState(); }
class _ComparePageState extends State<ComparePage> {
  Product? a, b;
  @override Widget build(BuildContext context) => Padding(padding: const EdgeInsets.all(18), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
    const BrandHeader(), const Text('قارن بين الأجهزة', style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900)),
    const SizedBox(height: 8), const Text('اختر منتجين للمقارنة بشكل تجريبي.'),
    const SizedBox(height: 16),
    _picker('الجهاز الأول', a, (p)=>setState(()=>a=p)),
    const SizedBox(height: 10), _picker('الجهاز الثاني', b, (p)=>setState(()=>b=p)),
    const SizedBox(height: 20),
    if(a!=null && b!=null) Container(width: double.infinity, padding: const EdgeInsets.all(18), decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(18)), child: Column(children: [
      Text('${a!.name}  مقابل  ${b!.name}', style: const TextStyle(fontWeight: FontWeight.w900)),
      const Divider(height: 24), Text('السعر الأول: ${a!.price} د.ع'), Text('السعر الثاني: ${b!.price} د.ع'),
      const SizedBox(height: 8), Text(a!.price < b!.price ? 'الأول أقل سعراً' : a!.price > b!.price ? 'الثاني أقل سعراً' : 'السعر متساوي'),
    ])),
  ]));
  Widget _picker(String label, Product? value, ValueChanged<Product?> changed) => DropdownButtonFormField<Product>(value: value, isExpanded: true, decoration: InputDecoration(labelText: label, filled: true, fillColor: Colors.white, border: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: BorderSide.none)), items: products.map((p)=>DropdownMenuItem(value:p, child: Text(p.name, overflow: TextOverflow.ellipsis))).toList(), onChanged: changed);
}

class ServicePage extends StatelessWidget {
  const ServicePage({super.key});
  @override Widget build(BuildContext context) => ListView(padding: const EdgeInsets.all(18), children: [
    const BrandHeader(), const Text('خدمات الإسناد', style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900)),
    const SizedBox(height: 15),
    _serviceCard(Icons.build_circle_outlined, 'الصيانة', 'واجهة تجريبية لعرض خدمات الصيانة ومعلوماتها.'),
    _serviceCard(Icons.swap_horiz, 'الاستبدال', 'واجهة تعريفية لاستبدال الأجهزة القديمة.'),
    _serviceCard(Icons.local_shipping_outlined, 'تتبع الطلب', 'التتبع غير متصل بأي طلبات حقيقية في هذه النسخة.'),
    _serviceCard(Icons.location_on_outlined, 'فروعنا', 'معلومات الفروع يمكن إضافتها لاحقاً.'),
  ]);
  Widget _serviceCard(IconData icon, String title, String subtitle) => Card(color: Colors.white, elevation: 0, margin: const EdgeInsets.only(bottom: 12), child: ListTile(contentPadding: const EdgeInsets.all(14), leading: CircleAvatar(backgroundColor: gold.withOpacity(.18), child: Icon(icon, color: ink)), title: Text(title, style: const TextStyle(fontWeight: FontWeight.w900)), subtitle: Text(subtitle)));
}
