import 'package:flutter/material.dart';

class MenuPage extends StatefulWidget {
  const MenuPage({Key? key}) : super(key: key);

  @override
  State<MenuPage> createState() => _MenuPageState();
}

class _MenuPageState extends State<MenuPage> {
  final List<Map<String, dynamic>> menuItems = [
    {
      'id': 1,
      'name': 'Classic Burger',
      'category': 'Burgers',
      'price': 8.99,
      'description': 'Juicy beef patty with fresh vegetables',
      'inStock': true,
      'preparationTime': '15 min',
      'calories': 450,
    },
    {
      'id': 2,
      'name': 'Chicken Burger',
      'category': 'Burgers',
      'price': 9.99,
      'description': 'Grilled chicken breast with special sauce',
      'inStock': true,
      'preparationTime': '12 min',
      'calories': 380,
    },
    {
      'id': 3,
      'name': 'Veggie Burger',
      'category': 'Burgers',
      'price': 7.99,
      'description': 'Plant-based patty with avocado',
      'inStock': true,
      'preparationTime': '10 min',
      'calories': 320,
    },
    {
      'id': 4,
      'name': 'Pad Thai',
      'category': 'Noodles',
      'price': 12.99,
      'description': 'Traditional Thai stir-fried noodles',
      'inStock': true,
      'preparationTime': '18 min',
      'calories': 520,
    },
    {
      'id': 5,
      'name': 'Ramen Bowl',
      'category': 'Noodles',
      'price': 13.99,
      'description': 'Japanese noodles in rich broth',
      'inStock': true,
      'preparationTime': '20 min',
      'calories': 580,
    },
    {
      'id': 6,
      'name': 'Spaghetti Carbonara',
      'category': 'Noodles',
      'price': 14.99,
      'description': 'Creamy pasta with bacon',
      'inStock': false,
      'preparationTime': '15 min',
      'calories': 650,
    },
    {
      'id': 7,
      'name': 'Fresh Lemonade',
      'category': 'Drinks',
      'price': 3.99,
      'description': 'Freshly squeezed lemon juice',
      'inStock': true,
      'preparationTime': '5 min',
      'calories': 120,
    },
    {
      'id': 8,
      'name': 'Mango Smoothie',
      'category': 'Drinks',
      'price': 5.99,
      'description': 'Tropical mango blend',
      'inStock': true,
      'preparationTime': '5 min',
      'calories': 180,
    },
    {
      'id': 9,
      'name': 'Iced Coffee',
      'category': 'Drinks',
      'price': 4.99,
      'description': 'Cold brew coffee with ice',
      'inStock': true,
      'preparationTime': '3 min',
      'calories': 90,
    },
    {
      'id': 10,
      'name': 'Chocolate Cake',
      'category': 'Desserts',
      'price': 6.99,
      'description': 'Rich chocolate layer cake',
      'inStock': true,
      'preparationTime': '8 min',
      'calories': 420,
    },
    {
      'id': 11,
      'name': 'Ice Cream Sundae',
      'category': 'Desserts',
      'price': 5.99,
      'description': 'Vanilla ice cream with toppings',
      'inStock': true,
      'preparationTime': '5 min',
      'calories': 350,
    },
    {
      'id': 12,
      'name': 'Cheesecake',
      'category': 'Desserts',
      'price': 7.99,
      'description': 'Creamy New York style cheesecake',
      'inStock': true,
      'preparationTime': '10 min',
      'calories': 480,
    },
  ];

  String selectedCategory = 'All';
  final List<String> categories = ['All', 'Burgers', 'Noodles', 'Drinks', 'Desserts'];
  String searchQuery = '';

  @override
  Widget build(BuildContext context) {
    final filteredItems = menuItems.where((item) {
      final matchesCategory = selectedCategory == 'All' || item['category'] == selectedCategory;
      final matchesSearch = item['name'].toString().toLowerCase().contains(searchQuery.toLowerCase());
      return matchesCategory && matchesSearch;
    }).toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _topMenu(),
        const SizedBox(height: 20),
        _searchAndFilter(),
        const SizedBox(height: 20),
        _statsCards(),
        const SizedBox(height: 20),
        _categoryTabs(),
        const SizedBox(height: 20),
        Expanded(
          child: ListView.builder(
            itemCount: filteredItems.length,
            itemBuilder: (context, index) {
              return _menuItemCard(filteredItems[index]);
            },
          ),
        ),
      ],
    );
  }

  Widget _topMenu() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Menu Management',
              style: TextStyle(
                color: Colors.black87,
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              'Manage your restaurant menu items',
              style: TextStyle(
                color: Colors.grey[600],
                fontSize: 12,
              ),
            ),
          ],
        ),
        ElevatedButton.icon(
          onPressed: () {},
          icon: const Icon(Icons.add, size: 18),
          label: const Text('Add Item'),
          style: ElevatedButton.styleFrom(
            primary: Colors.deepOrange,
            onPrimary: Colors.white,
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
          ),
        ),
      ],
    );
  }

  Widget _searchAndFilter() {
    return Row(
      children: [
        Expanded(
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            height: 45,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              color: Colors.grey[100],
              border: Border.all(color: Colors.grey[300]!, width: 1),
            ),
            child: Row(
              children: [
                Icon(Icons.search, color: Colors.grey[600]),
                const SizedBox(width: 10),
                Expanded(
                  child: TextField(
                    onChanged: (value) {
                      setState(() {
                        searchQuery = value;
                      });
                    },
                    decoration: InputDecoration(
                      hintText: 'Search menu items...',
                      hintStyle: TextStyle(color: Colors.grey[600], fontSize: 14),
                      border: InputBorder.none,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(width: 12),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            color: Colors.white,
            border: Border.all(color: Colors.grey[300]!, width: 1),
          ),
          child: Row(
            children: [
              Icon(Icons.filter_list, color: Colors.grey[700], size: 20),
              const SizedBox(width: 8),
              Text(
                'Filter',
                style: TextStyle(color: Colors.grey[700], fontWeight: FontWeight.w600),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _statsCards() {
    return Row(
      children: [
        Expanded(
          child: _statCard('Total Items', '${menuItems.length}', Icons.restaurant_menu, Colors.blue),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _statCard('In Stock', '${menuItems.where((i) => i['inStock']).length}', Icons.check_circle, Colors.green),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _statCard('Out of Stock', '${menuItems.where((i) => !i['inStock']).length}', Icons.remove_circle, Colors.red),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _statCard('Categories', '${categories.length - 1}', Icons.category, Colors.orange),
        ),
      ],
    );
  }

  Widget _statCard(String title, String value, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: Colors.white,
        border: Border.all(color: Colors.grey[300]!, width: 1),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              color: color.withOpacity(0.1),
            ),
            child: Icon(icon, color: color, size: 24),
          ),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                value,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
              Text(
                title,
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey[600],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _categoryTabs() {
    return Container(
      height: 45,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: categories.length,
        itemBuilder: (context, index) {
          final category = categories[index];
          final isSelected = selectedCategory == category;
          return GestureDetector(
            onTap: () {
              setState(() {
                selectedCategory = category;
              });
            },
            child: Container(
              margin: const EdgeInsets.only(right: 12),
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                color: isSelected ? Colors.deepOrange : Colors.white,
                border: Border.all(
                  color: isSelected ? Colors.deepOrange : Colors.grey[300]!,
                  width: 1,
                ),
              ),
              child: Center(
                child: Text(
                  category,
                  style: TextStyle(
                    color: isSelected ? Colors.white : Colors.black87,
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _menuItemCard(Map<String, dynamic> item) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: Colors.white,
        border: Border.all(color: Colors.grey[300]!, width: 1),
      ),
      child: Row(
        children: [
          Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              color: Colors.deepOrange.withOpacity(0.1),
            ),
            child: Icon(
              Icons.fastfood,
              color: Colors.deepOrange,
              size: 40,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      item['name'],
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        color: item['inStock'] ? Colors.green.withOpacity(0.1) : Colors.red.withOpacity(0.1),
                      ),
                      child: Text(
                        item['inStock'] ? 'In Stock' : 'Out of Stock',
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                          color: item['inStock'] ? Colors.green : Colors.red,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Text(
                  item['description'],
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey[600],
                  ),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Icon(Icons.access_time, size: 14, color: Colors.grey[600]),
                    const SizedBox(width: 4),
                    Text(
                      item['preparationTime'],
                      style: TextStyle(fontSize: 11, color: Colors.grey[600]),
                    ),
                    const SizedBox(width: 16),
                    Icon(Icons.local_fire_department, size: 14, color: Colors.grey[600]),
                    const SizedBox(width: 4),
                    Text(
                      '${item['calories']} cal',
                      style: TextStyle(fontSize: 11, color: Colors.grey[600]),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                '\$${item['price'].toStringAsFixed(2)}',
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.deepOrange,
                ),
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  IconButton(
                    onPressed: () {},
                    icon: const Icon(Icons.edit, size: 20),
                    color: Colors.blue,
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints(),
                  ),
                  const SizedBox(width: 12),
                  IconButton(
                    onPressed: () {},
                    icon: const Icon(Icons.delete, size: 20),
                    color: Colors.red,
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints(),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
} 