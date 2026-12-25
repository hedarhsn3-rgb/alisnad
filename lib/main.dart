import 'dart:async';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

void main() => runApp(const AlisnadReplica());

const red = Color(0xFFD92732);
const dark = Color(0xFF25272B);
const muted = Color(0xFF777B82);
const page = Color(0xFFF7F7F8);
const line = Color(0xFFE9EAEC);

class Product {
  final String name, brand, category, image;
  final int price;
  final String? oldPrice;
  final String availability;
  const Product(this.name, this.brand, this.category, this.price, this.image,
      {this.oldPrice, this.availability = 'متوفر'});
}

const products = <Product>[
  Product('باور بنك هوكو J 146', 'هوكو', 'اكسسوارات', 15000,
    'https://img.alisnad.iq/product/c8e4d679-be7c-4aaa-979f-0d233b60ffc4.webp'),
  Product('نوكيا 3210', 'نوكيا', 'أجهزة الموبايل', 81250,
    'https://img.alisnad.iq/products/nokia-3210-766415/0957caa2a35ed4d395d2eb7d3b0e88d0-w1600.webp'),
  Product('سماعة بلوتوث N8 / Acefast', 'Acefast', 'صوتيات', 25000,
    'https://img.alisnad.iq/products/n-8-acefast-36c2bb/2980d472c62d8501d6b53877b249bebd-w1600.webp'),
  Product('شاحن واتش', 'عام', 'اكسسوارات', 12000,
    'https://img.alisnad.iq/products/item-21278d/cc9629c3c5f2d55f5faab3aa125e7e94-w1600.webp'),
  Product('إضاءة LED YM C19', 'عام', 'اكسسوارات', 45000,
    'https://img.alisnad.iq/product/7646dcef-f746-4ab4-a69c-9ea032720b5f.webp'),
  Product('سبيكر 8802 QL', 'عام', 'صوتيات', 90000,
    'https://img.alisnad.iq/product/6e07a3d3-7501-4ef7-b48b-fce4bcc76c0f.webp',
    availability: 'كمية محدودة'),
  Product('شاومي 17T برو 512GB / 12GB', 'شاومي', 'أجهزة الموبايل', 1065000,
    'https://img.alisnad.iq/products/mi-17-t-pro-512-12-498816/dc2f03250b61505ef7c5d04b7df86572-w1600.webp'),
  Product('سبيكر 8808', 'عام', 'صوتيات', 165000,
    'https://img.alisnad.iq/product/c8e4d679-be7c-4aaa-979f-0d233b60ffc4.webp',
    oldPrice: '185,000'),
  Product('سبيكر DR-6619', 'عام', 'صوتيات', 115000,
    'https://img.alisnad.iq/product/c914eeb9-2c0e-47cb-a502-874a36e1ac68.webp',
    oldPrice: '125,000'),
  Product('سبيكر CH-1280', 'عام', 'صوتيات', 100000,
    'https://img.alisnad.iq/product/7cbea470-ad1d-41d2-a6df-092f92716894.webp',
    oldPrice: '115,000'),
  Product('سبيكر 817', 'عام', 'صوتيات', 130000,
    'https://img.alisnad.iq/product/019e12f1-e3fb-4f18-94da-d12eeb6cef7e.webp',
    oldPrice: '150,000'),
  Product('سبيكر MRD-1010Y', 'عام', 'صوتيات', 200000,
    'https://img.alisnad.iq/product/4de4b5d7-9d86-424d-b01d-d62f3e2bc013.webp',
    oldPrice: '225,000'),
];

class AlisnadReplica extends StatelessWidget {
  const AlisnadReplica({super.key});
  @override
  Widget build(BuildContext context) {
    final theme = ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: page,
      colorScheme: ColorScheme.fromSeed(seedColor: red, primary: red),
      textTheme: GoogleFonts.cairoTextTheme(),
      appBarTheme: const AppBarTheme(backgroundColor: Colors.white, foregroundColor: dark, elevation: 0),
    );
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'الإسناد',
      theme: theme,
      home: const AppShell(),
    );
  }
}

class AppShell extends StatefulWidget {
  const AppShell({super.key});
  @override State<AppShell> createState() => _AppShellState();
}
class _AppShellState extends State<AppShell> {
  int tab = 0;
  final List<Product> cart = [];
  void add(Product p) {
    setState(() => cart.add(p));
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text('تمت إضافة ${p.name} للسلة التجريبية'),
      behavior: SnackBarBehavior.floating,
      backgroundColor: dark,
      duration: const Duration(seconds: 2),
    ));
  }
  void open(Product p) => Navigator.push(context, MaterialPageRoute(
    builder: (_) => ProductDetails(product: p, onAdd: () => add(p))));
  @override
  Widget build(BuildContext context) {
    final pages = [
      HomePage(onShop: () => setState(() => tab = 1), onAdd: add, onOpen: open),
      StorePage(onAdd: add, onOpen: open),
      ComparePage(),
      ServicesPage(),
      CartPage(cart: cart, onRemove: (i) => setState(() => cart.removeAt(i))),
    ];
    return Directionality(textDirection: TextDirection.rtl, child: Scaffold(
      body: SafeArea(child: IndexedStack(index: tab, children: pages)),
      bottomNavigationBar: NavigationBar(
        selectedIndex: tab,
        onDestinationSelected: (v) => setState(() => tab = v),
        backgroundColor: Colors.white,
        indicatorColor: red.withOpacity(.10),
        destinations: [
          const NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home), label: 'الرئيسية'),
          const NavigationDestination(icon: Icon(Icons.storefront_outlined), selectedIcon: Icon(Icons.storefront), label: 'المتجر'),
          const NavigationDestination(icon: Icon(Icons.compare_arrows), label: 'المقارنة'),
          const NavigationDestination(icon: Icon(Icons.build_outlined), label: 'الصيانة'),
          NavigationDestination(icon: Badge(label: Text('${cart.length}'), isLabelVisible: cart.isNotEmpty, child: const Icon(Icons.shopping_bag_outlined)), label: 'السلة'),
        ],
      ),
    ));
  }
}

class TopHeader extends StatelessWidget {
  const TopHeader({super.key, this.searchAction});
  final VoidCallback? searchAction;
  @override
  Widget build(BuildContext context) => Container(
    color: Colors.white,
    padding: const EdgeInsets.fromLTRB(15, 11, 15, 11),
    child: Row(children: [
      Container(width: 43, height: 43, decoration: BoxDecoration(color: dark, borderRadius: BorderRadius.circular(13)),
        child: const Center(child: Text('إ', style: TextStyle(color: Colors.white, fontSize: 25, fontWeight: FontWeight.w900)))),
      const SizedBox(width: 10),
      const Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text('شركة الإسناد', style: TextStyle(fontWeight: FontWeight.w900, fontSize: 17, color: dark)),
        Text('لتجارة الهاتف النقال', style: TextStyle(color: muted, fontSize: 10)),
      ])),
      IconButton(onPressed: searchAction, icon: const Icon(Icons.search, color: dark)),
      IconButton(onPressed: () {}, icon: const Icon(Icons.support_agent, color: dark)),
    ]),
  );
}

class HomePage extends StatefulWidget {
  const HomePage({super.key, required this.onShop, required this.onAdd, required this.onOpen});
  final VoidCallback onShop;
  final void Function(Product) onAdd;
  final void Function(Product) onOpen;
  @override State<HomePage> createState() => _HomePageState();
}
class _HomePageState extends State<HomePage> {
  final controller = PageController(viewportFraction: .93);
  int bannerIndex = 0;
  Timer? timer;
  final banners = const [
    ('https://img.alisnad.iq/promo/home/63a6562bdf7401aed81fd5108c3ba753-w1680.webp', 'الأجهزة الرائدة وصلت', 'Xiaomi 17T Pro · Galaxy S26 Ultra · Tecno Camon 50 Ultra'),
    ('https://img.alisnad.iq/product/048205dd-18cf-45c7-9bd4-0c52ad87f1d6-w1000.webp', 'تكنو بوفا 8 برو 5G', 'إصدار محدود بتصميم تونينو لامبورغيني'),
    ('https://img.alisnad.iq/product/6e07a3d3-7501-4ef7-b48b-fce4bcc76c0f.webp', 'عالم الصوتيات', 'اختيارات متنوعة من السماعات والسبيكرات'),
  ];
  @override void initState() {
    super.initState();
    timer = Timer.periodic(const Duration(seconds: 5), (_) {
      if (!mounted) return;
      final next = (bannerIndex + 1) % banners.length;
      controller.animateToPage(next, duration: const Duration(milliseconds: 650), curve: Curves.easeInOutCubic);
    });
  }
  @override void dispose() { timer?.cancel(); controller.dispose(); super.dispose(); }
  @override
  Widget build(BuildContext context) => CustomScrollView(slivers: [
    SliverToBoxAdapter(child: TopHeader(searchAction: widget.onShop)),
    SliverToBoxAdapter(child: Container(color: dark, padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
      child: const Row(children: [
        Icon(Icons.verified_user_outlined, color: Colors.white, size: 15),
        SizedBox(width: 7), Expanded(child: Text('ضمان صيانة سنة كاملة', style: TextStyle(color: Colors.white, fontSize: 11))),
        Icon(Icons.local_shipping_outlined, color: Colors.white, size: 15),
        SizedBox(width: 6), Text('توصيل لكل العراق', style: TextStyle(color: Colors.white, fontSize: 11)),
      ]))),
    SliverToBoxAdapter(
      child: Padding(
        padding: const EdgeInsets.only(top: 14),
        child: SizedBox(
          height: 190,
          child: PageView.builder(
            controller: controller,
            itemCount: banners.length,
            onPageChanged: (i) => setState(() => bannerIndex = i),
            itemBuilder: (_, i) => Padding(
              padding: const EdgeInsets.symmetric(horizontal: 5),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(17),
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    Image.network(
                      banners[i].$1,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => Container(color: dark),
                    ),
                    DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.centerRight,
                          end: Alignment.centerLeft,
                          colors: [Colors.black.withOpacity(.68), Colors.transparent],
                        ),
                      ),
                    ),
                    Positioned(
                      right: 17, bottom: 18, left: 17,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(banners[i].$2, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 19)),
                          const SizedBox(height: 4),
                          Text(banners[i].$3, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(color: Colors.white, fontSize: 11)),
                          const SizedBox(height: 10),
                          const Text('تسوق الآن ←', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    ),
    SliverToBoxAdapter(child: Padding(padding: const EdgeInsets.only(top: 8), child: Row(mainAxisAlignment: MainAxisAlignment.center, children: List.generate(banners.length, (i)=>AnimatedContainer(duration: const Duration(milliseconds: 250), margin: const EdgeInsets.symmetric(horizontal: 3), width: i==bannerIndex?20:6, height: 6, decoration: BoxDecoration(color: i==bannerIndex?red:Colors.black26, borderRadius: BorderRadius.circular(8))))))),
    SliverToBoxAdapter(child: Padding(padding: const EdgeInsets.fromLTRB(17, 22, 17, 11), child: Row(children: [const Expanded(child: Text('تسوق حسب الفئة', style: TextStyle(fontSize: 19, fontWeight: FontWeight.w900))), TextButton(onPressed: widget.onShop, child: const Text('عرض الكل'))]))),
    SliverToBoxAdapter(child: SizedBox(height: 105, child: ListView(scrollDirection: Axis.horizontal, padding: const EdgeInsets.symmetric(horizontal: 12), children: const [
      CategoryChip('أجهزة الموبايل','MOBILES',Icons.smartphone), CategoryChip('أجهزة لوحية','TABLETS',Icons.tablet_android), CategoryChip('ساعات','WATCHES',Icons.watch), CategoryChip('صوتيات','AUDIO',Icons.headphones), CategoryChip('اكسسوارات','ACCESSORIES',Icons.cable), CategoryChip('حافظات الأجهزة','CASES',Icons.phone_iphone), CategoryChip('أجهزة مستعملة','USED',Icons.devices),
    ]))),
    SliverToBoxAdapter(child: Padding(padding: const EdgeInsets.fromLTRB(17, 23, 17, 10), child: Row(children: [const Expanded(child: Text('عروض الزيارة', style: TextStyle(fontSize: 19, fontWeight: FontWeight.w900))), TextButton(onPressed: widget.onShop, child: const Text('كل العروض'))]))),
    SliverToBoxAdapter(
      child: SizedBox(
        height: 240,
        child: ListView(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 12),
          children: products.skip(7).take(5).map((p) {
            return SizedBox(
              width: 158,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 5),
                child: ProductCard(product: p, onAdd: () => widget.onAdd(p), onTap: () => widget.onOpen(p)),
              ),
            );
          }).toList(),
        ),
      ),
    ),
    SliverToBoxAdapter(child: SectionHeader(title: 'الأكثر مبيعاً', action: widget.onShop)),
    productGrid(products.take(6).toList(), widget.onAdd, widget.onOpen),
    SliverToBoxAdapter(child: SectionHeader(title: 'عالم الألعاب والأجهزة الرائدة', action: widget.onShop)),
    productGrid(products.skip(6).take(6).toList(), widget.onAdd, widget.onOpen),
    SliverToBoxAdapter(child: Padding(padding: const EdgeInsets.all(15), child: Container(padding: const EdgeInsets.all(18), decoration: BoxDecoration(color: dark, borderRadius: BorderRadius.circular(18)), child: Row(children: [
      const Icon(Icons.build_circle_outlined, color: Colors.white, size: 36), const SizedBox(width: 12),
      const Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text('مركز صيانة معتمد', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 17)), Text('شاشة مكسورة؟ بطارية لا تعمل؟', style: TextStyle(color: Colors.white70, fontSize: 12))])),
      FilledButton(onPressed: ()=>Navigator.push(context, MaterialPageRoute(builder: (_)=>const ServicesPage())), style: FilledButton.styleFrom(backgroundColor:red), child: const Text('احجز')),
    ])))),
    SliverToBoxAdapter(child: SectionHeader(title: 'وصل حديثاً', action: widget.onShop)),
    productGrid(products.reversed.take(6).toList(), widget.onAdd, widget.onOpen),
    SliverToBoxAdapter(child: const SizedBox(height: 24)),
  ]);
}

Widget productGrid(List<Product> items, void Function(Product) add, void Function(Product) open) => SliverPadding(
  padding: const EdgeInsets.symmetric(horizontal: 13),
  sliver: SliverGrid(delegate: SliverChildBuilderDelegate((_,i)=>ProductCard(product:items[i],onAdd:()=>add(items[i]),onTap:()=>open(items[i])), childCount:items.length),
    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount:2, childAspectRatio:.68, crossAxisSpacing:10, mainAxisSpacing:10)),
);

class CategoryChip extends StatelessWidget {
  const CategoryChip(this.name,this.english,this.icon,{super.key});
  final String name,english; final IconData icon;
  @override Widget build(BuildContext context)=>Container(width:94, margin:const EdgeInsets.symmetric(horizontal:4), padding:const EdgeInsets.all(9),
    decoration:BoxDecoration(color:Colors.white,border:Border.all(color:line),borderRadius:BorderRadius.circular(13)),
    child:Column(mainAxisAlignment:MainAxisAlignment.center,children:[Icon(icon,color:red,size:25),const SizedBox(height:5),Text(name,textAlign:TextAlign.center,maxLines:1,overflow:TextOverflow.ellipsis,style:const TextStyle(fontWeight:FontWeight.bold,fontSize:10)),Text(english,style:const TextStyle(color:muted,fontSize:7,letterSpacing:.5))]));
}
class SectionHeader extends StatelessWidget {
  const SectionHeader({super.key,required this.title,required this.action});
  final String title; final VoidCallback action;
  @override Widget build(BuildContext context)=>Padding(padding:const EdgeInsets.fromLTRB(17,22,17,10),child:Row(children:[Expanded(child:Text(title,style:const TextStyle(fontSize:18,fontWeight:FontWeight.w900))),TextButton(onPressed:action,child:const Text('عرض الكل'))]));
}

class ProductCard extends StatelessWidget {
  const ProductCard({super.key,required this.product,required this.onAdd,required this.onTap});
  final Product product; final VoidCallback onAdd,onTap;
  @override Widget build(BuildContext context)=>Material(color:Colors.white,borderRadius:BorderRadius.circular(15),child:InkWell(onTap:onTap,borderRadius:BorderRadius.circular(15),
    child: Padding(padding:const EdgeInsets.all(9),child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
      Expanded(child:Stack(children:[
        Positioned.fill(child: ClipRRect(borderRadius:BorderRadius.circular(10),child:Image.network(product.image,fit:BoxFit.contain,errorBuilder:(_,__,___)=>const Center(child:Icon(Icons.image_not_supported_outlined,size:40,color:Colors.black26))))),
        if(product.oldPrice!=null) Positioned(right:5,top:5,child:Container(padding:const EdgeInsets.symmetric(horizontal:6,vertical:3),decoration:BoxDecoration(color:red,borderRadius:BorderRadius.circular(5)),child:const Text('عرض',style:TextStyle(color:Colors.white,fontSize:9,fontWeight:FontWeight.bold)))),
      ])),
      const SizedBox(height:7), Text(product.brand,style:const TextStyle(color:muted,fontSize:10)),
      Text(product.name,maxLines:2,overflow:TextOverflow.ellipsis,style:const TextStyle(fontSize:11,fontWeight:FontWeight.w800,height:1.35)),
      const SizedBox(height:4), Text(product.availability,style:const TextStyle(color:Color(0xFF26834A),fontSize:9)),
      const SizedBox(height:3), Text('${product.price.toString()} د.ع',style:const TextStyle(color:dark,fontWeight:FontWeight.w900,fontSize:12)),
      const SizedBox(height:6), SizedBox(width:double.infinity,height:31,child:FilledButton(onPressed:onAdd,style:FilledButton.styleFrom(backgroundColor:red,foregroundColor:Colors.white,padding:EdgeInsets.zero,shape:RoundedRectangleBorder(borderRadius:BorderRadius.circular(7))),child:const Text('أضف للسلة',style:TextStyle(fontSize:10)))),
    ]))));
}

class StorePage extends StatefulWidget {
  const StorePage({super.key,required this.onAdd,required this.onOpen});
  final void Function(Product) onAdd; final void Function(Product) onOpen;
  @override State<StorePage> createState()=>_StorePageState();
}
class _StorePageState extends State<StorePage>{
  String query='', category='الكل';
  final ctrl=TextEditingController();
  final cats=['الكل','أجهزة الموبايل','أجهزة لوحية','أجهزة مستعملة','ساعات','اكسسوارات','صوتيات'];
  @override void dispose(){ctrl.dispose();super.dispose();}
  @override Widget build(BuildContext context){
    final list=products.where((p)=>(category=='الكل'||p.category==category)&&('${p.name} ${p.brand}'.toLowerCase().contains(query.toLowerCase()))).toList();
    return Column(children:[
      const TopHeader(),
      Padding(padding:const EdgeInsets.fromLTRB(14,8,14,7),child:TextField(controller:ctrl,onChanged:(v)=>setState(()=>query=v),decoration:InputDecoration(hintText:'ابحث بالاسم أو الماركة أو الموديل',prefixIcon:const Icon(Icons.search),filled:true,fillColor:Colors.white,border:OutlineInputBorder(borderRadius:BorderRadius.circular(12),borderSide:BorderSide.none)))),
      SizedBox(
        height: 42,
        child: ListView(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 10),
          children: cats.map((c) => Padding(
            padding: const EdgeInsets.symmetric(horizontal: 3),
            child: ChoiceChip(
              label: Text(c, style: const TextStyle(fontSize: 11)),
              selected: category == c,
              selectedColor: red.withOpacity(.13),
              onSelected: (_) => setState(() => category = c),
            ),
          )).toList(),
        ),
      ),
      Padding(padding:const EdgeInsets.fromLTRB(16,12,16,10),child:Row(children:[const Expanded(child:Text('كتالوج المنتجات',style:TextStyle(fontWeight:FontWeight.w900,fontSize:19))),Text('${list.length} منتج',style:const TextStyle(color:muted,fontSize:12))])),
      Expanded(child:list.isEmpty?const Center(child:Text('ماكو نتائج مطابقة')):GridView.builder(padding:const EdgeInsets.fromLTRB(13,0,13,20),itemCount:list.length,gridDelegate:const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount:2,childAspectRatio:.68,crossAxisSpacing:10,mainAxisSpacing:10),itemBuilder:(_,i)=>ProductCard(product:list[i],onAdd:()=>widget.onAdd(list[i]),onTap:()=>widget.onOpen(list[i])))),
    ]);
  }
}

class ProductDetails extends StatelessWidget {
  const ProductDetails({super.key,required this.product,required this.onAdd});
  final Product product; final VoidCallback onAdd;
  @override Widget build(BuildContext context)=>Directionality(textDirection:TextDirection.rtl,child:Scaffold(
    appBar:AppBar(title:const Text('تفاصيل المنتج')),
    body:Padding(padding:const EdgeInsets.all(18),child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
      Expanded(child:Container(width:double.infinity,decoration:BoxDecoration(color:Colors.white,borderRadius:BorderRadius.circular(17)),child:Image.network(product.image,fit:BoxFit.contain,errorBuilder:(_,__,___)=>const Icon(Icons.image_not_supported,size:60)))),
      const SizedBox(height:15),Text(product.brand,style:const TextStyle(color:muted)),Text(product.name,style:const TextStyle(fontSize:22,fontWeight:FontWeight.w900)),
      const SizedBox(height:8),Text('${product.price} د.ع',style:const TextStyle(color:red,fontSize:20,fontWeight:FontWeight.w900)),
      const SizedBox(height:10),const Text('بيانات عرض تجريبية. الأسعار والتوفر ليست مرتبطة بمخزون المتجر المباشر.',style:TextStyle(color:muted,fontSize:12)),
      const SizedBox(height:16),SizedBox(width:double.infinity,child:FilledButton(onPressed:onAdd,style:FilledButton.styleFrom(backgroundColor:red),child:const Text('أضف للسلة التجريبية'))),
    ]))));
}

class CartPage extends StatelessWidget {
  const CartPage({super.key,required this.cart,required this.onRemove});
  final List<Product> cart; final void Function(int) onRemove;
  @override Widget build(BuildContext context)=>Column(children:[
    const TopHeader(),const Padding(padding:EdgeInsets.all(16),child:Align(alignment:Alignment.centerRight,child:Text('سلة التسوق',style:TextStyle(fontSize:21,fontWeight:FontWeight.w900)))),
    if(cart.isEmpty)const Expanded(child:Center(child:Column(mainAxisSize:MainAxisSize.min,children:[Icon(Icons.shopping_bag_outlined,size:60,color:Colors.black26),SizedBox(height:10),Text('السلة فارغة')]))),
    if(cart.isNotEmpty)Expanded(child:ListView.builder(itemCount:cart.length,itemBuilder:(_,i)=>Card(color:Colors.white,elevation:0,margin:const EdgeInsets.symmetric(horizontal:13,vertical:5),child:ListTile(leading:SizedBox(width:45,child:Image.network(cart[i].image,fit:BoxFit.contain)),title:Text(cart[i].name,style:const TextStyle(fontSize:12,fontWeight:FontWeight.bold)),subtitle:Text('${cart[i].price} د.ع'),trailing:IconButton(onPressed:()=>onRemove(i),icon:const Icon(Icons.delete_outline,color:red)))))),
    if(cart.isNotEmpty)const Padding(padding:EdgeInsets.all(16),child:Text('هذه سلة محلية للتجربة فقط — لا يوجد دفع أو إرسال طلب حقيقي.',textAlign:TextAlign.center,style:TextStyle(color:muted,fontSize:12))),
  ]);
}

class ComparePage extends StatefulWidget { @override State<ComparePage> createState()=>_ComparePageState(); }
class _ComparePageState extends State<ComparePage>{
  Product? a,b;
  @override Widget build(BuildContext context)=>ListView(padding:const EdgeInsets.all(16),children:[
    const TopHeader(),const Text('قارن بين الأجهزة',style:TextStyle(fontSize:22,fontWeight:FontWeight.w900)),const SizedBox(height:7),const Text('اختر جهازين لمقارنة السعر بشكل تجريبي.',style:TextStyle(color:muted)),
    const SizedBox(height:15),_select('الجهاز الأول',a,(p)=>setState(()=>a=p)),const SizedBox(height:10),_select('الجهاز الثاني',b,(p)=>setState(()=>b=p)),
    if(a!=null&&b!=null)Container(margin:const EdgeInsets.only(top:18),padding:const EdgeInsets.all(17),decoration:BoxDecoration(color:Colors.white,borderRadius:BorderRadius.circular(14)),child:Column(children:[
      Text('${a!.name}  ×  ${b!.name}',style:const TextStyle(fontWeight:FontWeight.w900)),const Divider(height:25),
      Text('السعر الأول: ${a!.price} د.ع'),Text('السعر الثاني: ${b!.price} د.ع'),
      const SizedBox(height:8),Text(a!.price<b!.price?'الأول أقل سعراً':a!.price>b!.price?'الثاني أقل سعراً':'السعر متساوي',style:const TextStyle(color:red,fontWeight:FontWeight.bold)),
    ])),
  ]);
  Widget _select(String label,Product? value,ValueChanged<Product?> onChanged)=>DropdownButtonFormField<Product>(value:value,isExpanded:true,decoration:InputDecoration(labelText:label,filled:true,fillColor:Colors.white,border:OutlineInputBorder(borderRadius:BorderRadius.circular(12),borderSide:BorderSide.none)),items:products.map((p)=>DropdownMenuItem(value:p,child:Text(p.name,overflow:TextOverflow.ellipsis))).toList(),onChanged:onChanged);
}

class ServicesPage extends StatelessWidget {
  const ServicesPage({super.key});
  @override Widget build(BuildContext context)=>ListView(padding:const EdgeInsets.all(16),children:[
    const TopHeader(),const Text('الخدمات',style:TextStyle(fontSize:22,fontWeight:FontWeight.w900)),const SizedBox(height:12),
    _service(Icons.build_circle_outlined,'الصيانة','واجهة تعريفية لحجز ومتابعة الصيانة — غير مرتبطة بالنظام الحقيقي.'),
    _service(Icons.swap_horiz,'الاستبدال','معلومات تجريبية عن استبدال الجهاز القديم.'),
    _service(Icons.local_shipping_outlined,'تتبع الطلب','لا توجد طلبات فعلية في هذه النسخة.'),
    _service(Icons.location_on_outlined,'فروعنا','معلومات الفروع يمكن إضافتها لاحقاً.'),
  ]);
  Widget _service(IconData icon,String title,String desc)=>Card(color:Colors.white,elevation:0,margin:const EdgeInsets.only(bottom:10),child:ListTile(contentPadding:const EdgeInsets.all(12),leading:CircleAvatar(backgroundColor:red.withOpacity(.1),child:Icon(icon,color:red)),title:Text(title,style:const TextStyle(fontWeight:FontWeight.w900)),subtitle:Text(desc,style:const TextStyle(fontSize:11))));
}
