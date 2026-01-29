import 'package:flutter/material.dart';
import 'package:flutter_pos_app/utils/responsive.dart';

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
  final List<String> categories = [
    'All',
    'Burgers',
    'Noodles',
    'Drinks',
    'Desserts'
  ];
  String searchQuery = '';
  final List<Map<String, dynamic>> orderItems = [
    {
      'image': 'items/1.png',
      'name': 'Original Burger',
      'price': 5.99,
      'quantity': 2,
    },
    {
      'image': 'items/2.png',
      'name': 'Double Burger',
      'price': 10.99,
      'quantity': 3,
    },
    {
      'image': 'items/6.png',
      'name': 'Special Black Burger',
      'price': 8.00,
      'quantity': 2,
    },
    {
      'image': 'items/4.png',
      'name': 'Special Cheese Burger',
      'price': 12.99,
      'quantity': 2,
    },
  ];

  @override
  Widget build(BuildContext context) {
    final filteredItems = menuItems.where((item) {
      final matchesCategory =
          selectedCategory == 'All' || item['category'] == selectedCategory;
      final matchesSearch = item['name']
          .toString()
          .toLowerCase()
          .contains(searchQuery.toLowerCase());
      return matchesCategory && matchesSearch;
    }).toList();

    final isDesktop = Responsive.isDesktop(context);
    final isTablet = Responsive.isTablet(context) && !isDesktop;

    if (isDesktop) {
      final sidePadding = Responsive.getPadding(context);
      final screenWidth = Responsive.getWidth(context);

      // Responsive sidebar widths based on screen size
      final leftSidebarWidth = screenWidth >= 1920
          ? Responsive.scaleWidth(360)
          : screenWidth >= 1440
              ? Responsive.scaleWidth(320)
              : Responsive.scaleWidth(280);

      final rightSidebarWidth = screenWidth >= 1920
          ? Responsive.scaleWidth(420)
          : screenWidth >= 1440
              ? Responsive.scaleWidth(380)
              : Responsive.scaleWidth(340);

      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _topMenu(),
          SizedBox(height: Responsive.scaleHeight(24)),
          Expanded(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Left Sidebar - Filters, Stats, Categories
                SizedBox(
                  width: leftSidebarWidth,
                  child: SingleChildScrollView(
                    padding: EdgeInsets.only(
                      right: sidePadding,
                      bottom: Responsive.scaleHeight(24),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _searchAndFilter(),
                        SizedBox(height: Responsive.scaleHeight(20)),
                        _statsCards(),
                        SizedBox(height: Responsive.scaleHeight(20)),
                        _categoryTabs(),
                      ],
                    ),
                  ),
                ),
                SizedBox(width: Responsive.scaleWidth(24)),
                // Middle Section - Menu Grid
                Expanded(
                  flex: 3,
                  child: _buildMenuGrid(filteredItems),
                ),
                SizedBox(width: Responsive.scaleWidth(24)),
                // Right Sidebar - Order Summary
                SizedBox(
                  width: rightSidebarWidth,
                  child: _orderSummary(isMobile: false),
                ),
              ],
            ),
          ),
        ],
      );
    }

    return SingleChildScrollView(
      padding: EdgeInsets.only(bottom: Responsive.scaleHeight(24)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _topMenu(),
          SizedBox(height: Responsive.scaleHeight(20)),
          _searchAndFilter(),
          SizedBox(height: Responsive.scaleHeight(20)),
          _statsCards(),
          SizedBox(height: Responsive.scaleHeight(20)),
          _categoryTabs(),
          SizedBox(height: Responsive.scaleHeight(20)),
          if (isTablet)
            _buildMenuGrid(
              filteredItems,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
            )
          else
            _buildMenuList(
              filteredItems,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
            ),
          SizedBox(height: Responsive.scaleHeight(24)),
          _orderSummary(isMobile: true),
        ],
      ),
    );
  }

  Widget _topMenu() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Menu Management',
              style: TextStyle(
                color: Colors.black87,
                fontSize: Responsive.getFontSize(context, 24),
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: Responsive.scaleHeight(6)),
            Text(
              'Manage your restaurant menu items',
              style: TextStyle(
                color: Colors.grey[600],
                fontSize: Responsive.getFontSize(context, 12),
              ),
            ),
          ],
        ),
        ElevatedButton.icon(
          onPressed: () {},
          icon: const Icon(Icons.add, size: 18),
          label: Text(
            'Add Item',
            style: TextStyle(
              fontSize: Responsive.getFontSize(context, 14),
              fontWeight: FontWeight.w600,
            ),
          ),
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.deepOrange,
            foregroundColor: Colors.white,
            padding: Responsive.scaledSymmetric(horizontal: 20, vertical: 12),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(Responsive.scaleRadius(10)),
            ),
          ),
        ),
      ],
    );
  }

  Widget _searchAndFilter() {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isCompact = constraints.maxWidth < 640;

        final searchField = Container(
          padding: Responsive.scaledSymmetric(horizontal: 20),
          height: Responsive.scaleHeight(45),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(Responsive.scaleRadius(12)),
            color: Colors.grey[100],
            border: Border.all(color: Colors.grey[300]!, width: 1),
          ),
          child: Row(
            children: [
              Icon(Icons.search, color: Colors.grey[600]),
              SizedBox(width: Responsive.scaleWidth(10)),
              Expanded(
                child: TextField(
                  onChanged: (value) {
                    setState(() {
                      searchQuery = value;
                    });
                  },
                  decoration: InputDecoration(
                    hintText: 'Search menu items...',
                    hintStyle: TextStyle(
                      color: Colors.grey[600],
                      fontSize: Responsive.getFontSize(context, 14),
                    ),
                    border: InputBorder.none,
                  ),
                ),
              ),
            ],
          ),
        );

        final filterButton = Container(
          padding: Responsive.scaledSymmetric(horizontal: 16, vertical: 12),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(Responsive.scaleRadius(12)),
            color: Colors.white,
            border: Border.all(color: Colors.grey[300]!, width: 1),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.filter_list,
                  color: Colors.grey[700], size: Responsive.scaleWidth(20)),
              SizedBox(width: Responsive.scaleWidth(8)),
              Text(
                'Filter',
                style: TextStyle(
                  color: Colors.grey[700],
                  fontWeight: FontWeight.w600,
                  fontSize: Responsive.getFontSize(context, 12),
                ),
              ),
            ],
          ),
        );

        if (isCompact) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              searchField,
              SizedBox(height: Responsive.scaleHeight(12)),
              SizedBox(width: double.infinity, child: filterButton),
            ],
          );
        }

        return Row(
          children: [
            Expanded(child: searchField),
            SizedBox(width: Responsive.scaleWidth(12)),
            filterButton,
          ],
        );
      },
    );
  }

  Widget _statsCards() {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isMobile = Responsive.isMobile(context);
        final isSmallPhone = Responsive.isSmallPhone(context);
        final isNarrow =
            constraints.maxWidth < 500; // Sidebar or narrow container

        if (isMobile) {
          if (isSmallPhone) {
            return Column(
              children: [
                _statCard('Total Items', '${menuItems.length}',
                    Icons.restaurant_menu, Colors.blue),
                SizedBox(height: Responsive.scaleHeight(12)),
                _statCard(
                    'In Stock',
                    '${menuItems.where((i) => i['inStock']).length}',
                    Icons.check_circle,
                    Colors.green),
                SizedBox(height: Responsive.scaleHeight(12)),
                _statCard(
                    'Out of Stock',
                    '${menuItems.where((i) => !i['inStock']).length}',
                    Icons.remove_circle,
                    Colors.red),
                SizedBox(height: Responsive.scaleHeight(12)),
                _statCard('Categories', '${categories.length - 1}',
                    Icons.category, Colors.orange),
              ],
            );
          }
          return Column(
            children: [
              Row(
                children: [
                  Expanded(
                    child: _statCard('Total Items', '${menuItems.length}',
                        Icons.restaurant_menu, Colors.blue),
                  ),
                  SizedBox(width: Responsive.scaleWidth(12)),
                  Expanded(
                    child: _statCard(
                        'In Stock',
                        '${menuItems.where((i) => i['inStock']).length}',
                        Icons.check_circle,
                        Colors.green),
                  ),
                ],
              ),
              SizedBox(height: Responsive.scaleHeight(12)),
              Row(
                children: [
                  Expanded(
                    child: _statCard(
                        'Out of Stock',
                        '${menuItems.where((i) => !i['inStock']).length}',
                        Icons.remove_circle,
                        Colors.red),
                  ),
                  SizedBox(width: Responsive.scaleWidth(12)),
                  Expanded(
                    child: _statCard('Categories', '${categories.length - 1}',
                        Icons.category, Colors.orange),
                  ),
                ],
              ),
            ],
          );
        }

        // Desktop: Use column layout in sidebar (narrow), row layout in main area
        if (isNarrow) {
          return Column(
            children: [
              _statCard('Total Items', '${menuItems.length}',
                  Icons.restaurant_menu, Colors.blue),
              SizedBox(height: Responsive.scaleHeight(12)),
              _statCard(
                  'In Stock',
                  '${menuItems.where((i) => i['inStock']).length}',
                  Icons.check_circle,
                  Colors.green),
              SizedBox(height: Responsive.scaleHeight(12)),
              _statCard(
                  'Out of Stock',
                  '${menuItems.where((i) => !i['inStock']).length}',
                  Icons.remove_circle,
                  Colors.red),
              SizedBox(height: Responsive.scaleHeight(12)),
              _statCard('Categories', '${categories.length - 1}',
                  Icons.category, Colors.orange),
            ],
          );
        }

        return Row(
          children: [
            Expanded(
              child: _statCard('Total Items', '${menuItems.length}',
                  Icons.restaurant_menu, Colors.blue),
            ),
            SizedBox(width: Responsive.scaleWidth(12)),
            Expanded(
              child: _statCard(
                  'In Stock',
                  '${menuItems.where((i) => i['inStock']).length}',
                  Icons.check_circle,
                  Colors.green),
            ),
            SizedBox(width: Responsive.scaleWidth(12)),
            Expanded(
              child: _statCard(
                  'Out of Stock',
                  '${menuItems.where((i) => !i['inStock']).length}',
                  Icons.remove_circle,
                  Colors.red),
            ),
            SizedBox(width: Responsive.scaleWidth(12)),
            Expanded(
              child: _statCard('Categories', '${categories.length - 1}',
                  Icons.category, Colors.orange),
            ),
          ],
        );
      },
    );
  }

  Widget _buildMenuGrid(List<Map<String, dynamic>> items,
      {bool shrinkWrap = false, ScrollPhysics? physics}) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isDesktop = Responsive.isDesktop(context);
        final isTablet = Responsive.isTablet(context) && !isDesktop;

        int crossAxisCount = 1;
        if (isDesktop) {
          if (constraints.maxWidth >= 2200) {
            crossAxisCount = 4;
          } else if (constraints.maxWidth >= 1600) {
            crossAxisCount = 3;
          } else {
            crossAxisCount = 2;
          }
        } else if (isTablet) {
          crossAxisCount = constraints.maxWidth >= 900 ? 3 : 2;
        } else {
          crossAxisCount = 1;
        }

        final horizontalPadding = Responsive.getPadding(context);
        final horizontalSpacing = Responsive.scaleWidth(16);
        final verticalSpacing = Responsive.scaleHeight(16);
        final double paddingWidth = horizontalPadding * 2;
        final double availableWidth = (constraints.maxWidth - paddingWidth)
            .clamp(120.0, constraints.maxWidth);
        final aspectRatio = _calculateGridAspectRatio(
          availableWidth,
          crossAxisCount,
          horizontalSpacing,
        );

        return GridView.builder(
          shrinkWrap: shrinkWrap,
          physics: physics,
          itemCount: items.length,
          padding: EdgeInsets.only(
            left: horizontalPadding,
            right: horizontalPadding,
            bottom: Responsive.scaleHeight(24),
          ),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: crossAxisCount.clamp(1, 4),
            crossAxisSpacing: horizontalSpacing,
            mainAxisSpacing: verticalSpacing,
            childAspectRatio: aspectRatio,
          ),
          itemBuilder: (context, index) => _menuItemCard(items[index]),
        );
      },
    );
  }

  Widget _buildMenuList(List<Map<String, dynamic>> items,
      {bool shrinkWrap = false, ScrollPhysics? physics}) {
    final horizontalPadding = Responsive.getPadding(context);
    return ListView.separated(
      shrinkWrap: shrinkWrap,
      physics: physics,
      itemCount: items.length,
      padding: EdgeInsets.only(
        left: horizontalPadding,
        right: horizontalPadding,
        bottom: Responsive.scaleHeight(24),
      ),
      separatorBuilder: (_, __) => SizedBox(height: Responsive.scaleHeight(12)),
      itemBuilder: (context, index) => _menuItemCard(items[index]),
    );
  }

  double _calculateGridAspectRatio(
      double availableWidth, int crossAxisCount, double spacing) {
    if (crossAxisCount <= 0) return 1.2;
    final totalSpacing = spacing * (crossAxisCount - 1);
    final usableWidth =
        (availableWidth - totalSpacing).clamp(100.0, availableWidth);
    final cardWidth = usableWidth / crossAxisCount;

    if (cardWidth >= 560) return 2.8;
    if (cardWidth >= 440) return 2.2;
    if (cardWidth >= 360) return 1.6;
    if (cardWidth >= 280) return 1.2;
    return 0.95;
  }

  Widget _statCard(String title, String value, IconData icon, Color color) {
    return Container(
      padding: Responsive.scaledPaddingAll(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(Responsive.scaleRadius(12)),
        color: Colors.white,
        border: Border.all(color: Colors.grey[300]!, width: 1),
      ),
      child: Row(
        children: [
          Container(
            padding: Responsive.scaledPaddingAll(10),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(Responsive.scaleRadius(10)),
              color: color.withOpacity(0.1),
            ),
            child: Icon(icon, color: color, size: Responsive.scaleWidth(24)),
          ),
          SizedBox(width: Responsive.scaleWidth(12)),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                value,
                style: TextStyle(
                  fontSize: Responsive.getFontSize(context, 20),
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
              Text(
                title,
                style: TextStyle(
                  fontSize: Responsive.getFontSize(context, 12),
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
      height: Responsive.scaleHeight(45),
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
              margin: EdgeInsets.only(right: Responsive.scaleWidth(12)),
              padding: Responsive.scaledSymmetric(horizontal: 24, vertical: 10),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(Responsive.scaleRadius(10)),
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
                    fontSize: Responsive.getFontSize(context, 14),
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
    return LayoutBuilder(
      builder: (context, constraints) {
        final bool isCompact = constraints.maxWidth < 520;
        final bool inStock = item['inStock'] as bool? ?? false;
        final num priceValue = (item['price'] as num?) ?? 0;
        final double iconEdge =
            isCompact ? Responsive.scaleWidth(60) : Responsive.scaleWidth(80);
        final double iconRadius = Responsive.scaleRadius(isCompact ? 8 : 10);
        final double iconSize =
            isCompact ? Responsive.scaleWidth(32) : Responsive.scaleWidth(40);
        final double containerPadding = isCompact ? 14 : 16;
        final double containerRadius = isCompact ? 10 : 12;
        final double horizontalGap = Responsive.scaleWidth(isCompact ? 12 : 16);
        final double descriptionSpacing = Responsive.scaleHeight(8);
        final double metaSpacing = Responsive.scaleHeight(12);

        final Widget icon = Container(
          width: iconEdge,
          height: iconEdge,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(iconRadius),
            color: Colors.deepOrange.withOpacity(0.1),
          ),
          child: Icon(Icons.fastfood, color: Colors.deepOrange, size: iconSize),
        );

        final Widget statusBadge = _statusBadge(context, inStock, isCompact);

        final Widget description = Text(
          item['description'],
          style: TextStyle(
            fontSize: Responsive.getFontSize(context, 12),
            color: Colors.grey[600],
          ),
          maxLines: isCompact ? 3 : 2,
          overflow: TextOverflow.ellipsis,
        );

        final Widget metaInfo = _buildMetaInfo(context, item, isCompact);

        final Widget price = Text(
          '\$${priceValue.toStringAsFixed(2)}',
          style: TextStyle(
            fontSize: Responsive.getFontSize(context, isCompact ? 18 : 20),
            fontWeight: FontWeight.bold,
            color: Colors.deepOrange,
          ),
        );

        final Widget actionButtons = _buildActionButtons(MainAxisAlignment.end);

        final Widget name = Text(
          item['name'],
          style: TextStyle(
            fontSize: Responsive.getFontSize(context, 16),
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        );

        if (isCompact) {
          return Container(
            padding: Responsive.scaledPaddingAll(containerPadding),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(
                  Responsive.scaleRadius(containerRadius)),
              color: Colors.white,
              border: Border.all(color: Colors.grey[300]!, width: 1),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    icon,
                    SizedBox(width: horizontalGap),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(child: name),
                              SizedBox(width: Responsive.scaleWidth(8)),
                              Flexible(child: statusBadge),
                            ],
                          ),
                          SizedBox(height: Responsive.scaleHeight(6)),
                          description,
                        ],
                      ),
                    ),
                  ],
                ),
                SizedBox(height: metaSpacing),
                metaInfo,
                SizedBox(height: metaSpacing),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    price,
                    actionButtons,
                  ],
                ),
              ],
            ),
          );
        }

        return Container(
          padding: Responsive.scaledPaddingAll(containerPadding),
          decoration: BoxDecoration(
            borderRadius:
                BorderRadius.circular(Responsive.scaleRadius(containerRadius)),
            color: Colors.white,
            border: Border.all(color: Colors.grey[300]!, width: 1),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              icon,
              SizedBox(width: horizontalGap),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(child: name),
                        SizedBox(width: Responsive.scaleWidth(12)),
                        Flexible(child: statusBadge),
                      ],
                    ),
                    SizedBox(height: descriptionSpacing),
                    description,
                    SizedBox(height: metaSpacing),
                    metaInfo,
                  ],
                ),
              ),
              SizedBox(width: horizontalGap),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  price,
                  SizedBox(height: metaSpacing),
                  actionButtons,
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildMetaInfo(
      BuildContext context, Map<String, dynamic> item, bool isCompact) {
    final metaItems = [
      _metaItem(context, Icons.access_time, item['preparationTime'].toString(),
          isCompact: isCompact),
      _metaItem(context, Icons.local_fire_department, '${item['calories']} cal',
          isCompact: isCompact),
    ];

    if (isCompact) {
      return Wrap(
        spacing: Responsive.scaleWidth(12),
        runSpacing: Responsive.scaleHeight(6),
        children: metaItems,
      );
    }

    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        metaItems[0],
        SizedBox(width: Responsive.scaleWidth(16)),
        metaItems[1],
      ],
    );
  }

  Widget _metaItem(BuildContext context, IconData icon, String label,
      {required bool isCompact}) {
    final double iconSize =
        isCompact ? Responsive.scaleWidth(12) : Responsive.scaleWidth(14);
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: iconSize, color: Colors.grey[600]),
        SizedBox(width: Responsive.scaleWidth(4)),
        Text(
          label,
          style: TextStyle(
            fontSize: Responsive.getFontSize(context, 11),
            color: Colors.grey[600],
          ),
        ),
      ],
    );
  }

  Widget _statusBadge(BuildContext context, bool inStock, bool isCompact) {
    final Color badgeColor = inStock ? Colors.green : Colors.red;
    final double horizontal = isCompact ? 8 : 10;
    final double vertical = isCompact ? 4 : 6;
    return Container(
      padding: Responsive.scaledSymmetric(
        horizontal: horizontal,
        vertical: vertical,
      ),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(Responsive.scaleRadius(8)),
        color: badgeColor.withOpacity(0.1),
      ),
      child: Text(
        inStock ? 'In Stock' : 'Out of Stock',
        style: TextStyle(
          fontSize: Responsive.getFontSize(context, 10),
          fontWeight: FontWeight.w600,
          color: badgeColor,
        ),
      ),
    );
  }

  Widget _buildActionButtons(MainAxisAlignment alignment) {
    return Row(
      mainAxisAlignment: alignment,
      mainAxisSize: MainAxisSize.min,
      children: [
        IconButton(
          onPressed: () {},
          icon: Icon(Icons.edit, size: Responsive.scaleWidth(20)),
          color: Colors.blue,
          padding: EdgeInsets.zero,
          constraints: const BoxConstraints(),
        ),
        SizedBox(width: Responsive.scaleWidth(12)),
        IconButton(
          onPressed: () {},
          icon: Icon(Icons.delete, size: Responsive.scaleWidth(20)),
          color: Colors.red,
          padding: EdgeInsets.zero,
          constraints: const BoxConstraints(),
        ),
      ],
    );
  }

  Widget _orderSummary({required bool isMobile}) {
    final double subtotal = orderItems.fold<double>(
        0,
        (sum, item) =>
            sum + (item['price'] as num) * (item['quantity'] as int));
    final double tax = subtotal * 0.1;
    final double total = subtotal + tax;

    final double fallbackHeight =
        isMobile ? Responsive.scaleHeight(520) : Responsive.scaleHeight(640);

    Widget buildContent() {
      return Column(
        children: [
          Container(
            padding: Responsive.scaledPaddingAll(16),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(Responsive.scaleRadius(12)),
              color: Colors.white,
              border: Border.all(color: Colors.grey[300]!, width: 1),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Order Summary',
                  style: TextStyle(
                    fontSize: Responsive.getFontSize(context, 18),
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
                SizedBox(height: Responsive.scaleHeight(12)),
                Text(
                  'Table 8',
                  style: TextStyle(
                    fontSize: Responsive.getFontSize(context, 12),
                    color: Colors.grey[600],
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: Responsive.scaleHeight(16)),
          Expanded(
            child: ListView.builder(
              padding: EdgeInsets.zero,
              itemCount: orderItems.length,
              itemBuilder: (context, index) {
                final item = orderItems[index];
                return _orderItemCard(
                  image: item['image'] as String,
                  title: item['name'] as String,
                  qty: '${item['quantity']}',
                  price: '\$${(item['price'] as num).toStringAsFixed(2)}',
                );
              },
            ),
          ),
          Container(
            padding: Responsive.scaledPaddingAll(20),
            margin: EdgeInsets.symmetric(vertical: Responsive.scaleHeight(10)),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(Responsive.scaleRadius(14)),
              color: Colors.grey[100],
              border: Border.all(color: Colors.grey[300]!, width: 1),
            ),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Sub Total',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                        fontSize: Responsive.getFontSize(context, 14),
                      ),
                    ),
                    Text(
                      '\$${subtotal.toStringAsFixed(2)}',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                        fontSize: Responsive.getFontSize(context, 14),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: Responsive.scaleHeight(20)),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Tax',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                        fontSize: Responsive.getFontSize(context, 14),
                      ),
                    ),
                    Text(
                      '\$${tax.toStringAsFixed(2)}',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                        fontSize: Responsive.getFontSize(context, 14),
                      ),
                    ),
                  ],
                ),
                Container(
                  margin: EdgeInsets.symmetric(
                      vertical: Responsive.scaleHeight(20)),
                  height: 2,
                  width: double.infinity,
                  color: Colors.grey[400],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Total',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                        fontSize: Responsive.getFontSize(context, 16),
                      ),
                    ),
                    Text(
                      '\$${total.toStringAsFixed(2)}',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                        fontSize: Responsive.getFontSize(context, 16),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: Responsive.scaleHeight(30)),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    foregroundColor: Colors.white,
                    backgroundColor: Colors.deepOrange,
                    padding: Responsive.scaledSymmetric(vertical: 8),
                    shape: RoundedRectangleBorder(
                      borderRadius:
                          BorderRadius.circular(Responsive.scaleRadius(8)),
                    ),
                  ),
                  onPressed: () {},
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.print, size: Responsive.scaleWidth(16)),
                      SizedBox(width: Responsive.scaleWidth(6)),
                      Text(
                        'Print Bills',
                        style: TextStyle(
                          fontSize: Responsive.getFontSize(context, 14),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      );
    }

    return LayoutBuilder(
      builder: (context, constraints) {
        final hasBoundedHeight = constraints.maxHeight.isFinite;
        final content = buildContent();

        if (hasBoundedHeight) {
          return content;
        }

        return SizedBox(
          height: fallbackHeight,
          child: content,
        );
      },
    );
  }

  Widget _orderItemCard({
    required String image,
    required String title,
    required String qty,
    required String price,
  }) {
    return Container(
      padding: Responsive.scaledPaddingAll(8),
      margin: EdgeInsets.only(bottom: Responsive.scaleHeight(10)),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(Responsive.scaleRadius(14)),
        color: Colors.grey[100],
        border: Border.all(color: Colors.grey[300]!, width: 1),
      ),
      child: Row(
        children: [
          Container(
            height: Responsive.scaleHeight(60),
            width: Responsive.scaleWidth(60),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(Responsive.scaleRadius(12)),
              color: Colors.deepOrange.withOpacity(0.1),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(Responsive.scaleRadius(12)),
              child: Image.asset(
                image,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    decoration: BoxDecoration(
                      borderRadius:
                          BorderRadius.circular(Responsive.scaleRadius(12)),
                      color: Colors.deepOrange.withOpacity(0.1),
                    ),
                    child: Center(
                      child: Icon(
                        Icons.fastfood_rounded,
                        size: Responsive.scaleWidth(30),
                        color: Colors.deepOrange,
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
          SizedBox(width: Responsive.scaleWidth(10)),
          Expanded(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Flexible(
                  child: Text(
                    title,
                    style: TextStyle(
                      fontSize: Responsive.getFontSize(context, 10),
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                SizedBox(height: Responsive.scaleHeight(6)),
                Text(
                  price,
                  style: TextStyle(
                    fontSize: Responsive.getFontSize(context, 14),
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                )
              ],
            ),
          ),
          Text(
            '$qty x',
            style: TextStyle(
              fontSize: Responsive.getFontSize(context, 16),
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
        ],
      ),
    );
  }
}
