import 'package:flutter/material.dart';
import 'api.dart';
import 'model/product.dart';

class ProductListScreen extends StatefulWidget {
  const ProductListScreen({super.key});

  @override
  State<ProductListScreen> createState() => _ProductListScreenState();
}

class _ProductListScreenState extends State<ProductListScreen> {
  late Future<List<Product>> futureProducts;
  int _selectedIndex = 0; // cho bottom nav

  @override
  void initState() {
    super.initState();
    futureProducts = testapi.getAllProducts();   // gọi API danh sách
  }

  void _onNavTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });

    // sau này có thể chuyển màn hình theo index
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Đang chọn tab: $index')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // APPBAR GIỐNG APP SHOP
      appBar: AppBar(
        title: const Text('Cửa hàng MiniShop'),
        centerTitle: false,
        actions: [
          IconButton(
            onPressed: () {
              // sau này làm search
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Tính năng tìm kiếm')),
              );
            },
            icon: const Icon(Icons.search),
          ),
          IconButton(
            onPressed: () {
              // sau này chuyển qua giỏ hàng
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Giỏ hàng của bạn')),
              );
            },
            icon: const Icon(Icons.shopping_cart_outlined),
          ),
        ],
      ),

      // NỘI DUNG: DANH SÁCH SẢN PHẨM
      body: FutureBuilder<List<Product>>(
        future: futureProducts,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(child: Text("Lỗi: ${snapshot.error}"));
          }

          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text("Không có sản phẩm"));
          }

          List<Product> products = snapshot.data!;

          return ListView.builder(
            padding: const EdgeInsets.all(8),
            itemCount: products.length,
            itemBuilder: (context, index) {
              Product p = products[index];

              return Card(
                margin: const EdgeInsets.symmetric(vertical: 8),
                elevation: 2,
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // ẢNH
                      ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: Image.network(
                          p.image,
                          width: 80,
                          height: 80,
                          fit: BoxFit.contain,
                        ),
                      ),
                      const SizedBox(width: 10),

                      // TÊN + GIÁ + NÚT
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Tên sản phẩm
                            Text(
                              p.title,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const SizedBox(height: 4),

                            // Giá
                            Text(
                              '\$${p.price}',
                              style: const TextStyle(
                                fontSize: 14,
                                color: Colors.teal,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 8),

                            // HÀNG NÚT: Sửa / Xóa / Mua
                            Row(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                TextButton.icon(
                                  onPressed: () {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        content: Text('Sửa sản phẩm #${p.id}'),
                                      ),
                                    );
                                  },
                                  icon: const Icon(Icons.edit, size: 18),
                                  label: const Text('Sửa'),
                                ),
                                TextButton.icon(
                                  onPressed: () {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        content: Text('Xóa sản phẩm #${p.id}'),
                                      ),
                                    );
                                  },
                                  icon: const Icon(Icons.delete, size: 18),
                                  label: const Text('Xóa'),
                                ),
                                FilledButton.icon(
                                  onPressed: () {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        content: Text('Mua sản phẩm #${p.id}'),
                                      ),
                                    );
                                  },
                                  icon: const Icon(Icons.shopping_bag, size: 18),
                                  label: const Text('Mua'),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),

      // NÚT THÊM SẢN PHẨM (FLOATING ACTION BUTTON)
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Thêm sản phẩm mới')),
          );
        },
        icon: const Icon(Icons.add),
        label: const Text('Thêm'),
      ),

      // BOTTOM NAV GIỐNG TASKBAR CỦA APP TMĐT
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: _onNavTapped,
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Trang chủ',
          ),
          NavigationDestination(
            icon: Icon(Icons.category_outlined),
            selectedIcon: Icon(Icons.category),
            label: 'Danh mục',
          ),
          NavigationDestination(
            icon: Icon(Icons.shopping_cart_outlined),
            selectedIcon: Icon(Icons.shopping_cart),
            label: 'Giỏ hàng',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person),
            label: 'Tài khoản',
          ),
        ],
      ),
    );
  }
}
