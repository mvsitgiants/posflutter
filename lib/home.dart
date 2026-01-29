import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_pos_app/utils/responsive.dart';
import 'package:flutter_pos_app/providers/menu_provider.dart';
import 'package:flutter_pos_app/providers/cart_provider.dart';
import 'package:flutter_pos_app/models/menu_item.dart';
import 'package:flutter_pos_app/models/order.dart';
import 'package:flutter_pos_app/services/print_service.dart';
import 'package:flutter_pos_app/services/excel_service.dart';
import 'package:flutter_pos_app/services/image_service.dart';
import 'dart:io';

class HomePage extends ConsumerStatefulWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  ConsumerState<HomePage> createState() => _HomePageState();
}

class _HomePageState extends ConsumerState<HomePage> {
  @override
  void initState() {
    super.initState();
    // Initialize Excel file on first load
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ExcelService.initExcelFile();
    });
  }

  @override
  Widget build(BuildContext context) {
    final isMobile = Responsive.isMobile(context);
    final isTablet = Responsive.isTablet(context);
    final crossAxisCount = Responsive.getGridColumns(context);
    final itemAspectRatio = Responsive.getItemAspectRatio(context);
    final padding = Responsive.getPadding(context);
    final filteredItems = ref.watch(filteredMenuItemsProvider);

    final menuCards = filteredItems.map((item) => _item(item)).toList();

    return isMobile || isTablet
        ? CustomScrollView(
            slivers: [
              SliverPadding(
                padding: EdgeInsets.symmetric(
                  horizontal: padding,
                  vertical: padding,
                ),
                sliver: SliverToBoxAdapter(
                  child: _topMenu(
                    title: 'Lorem Restourant',
                    subTitle: DateTime.now().toString().split(' ')[0],
                    action: _search(),
                    isMobile: true,
                  ),
                ),
              ),
              SliverToBoxAdapter(
                child: Container(
                  height: Responsive.isSmallPhone(context) ? 90 : 100,
                  padding: EdgeInsets.symmetric(
                    vertical: Responsive.isSmallPhone(context) ? 16 : 24,
                    horizontal: padding,
                  ),
                  child: _categoryTabs(),
                ),
              ),
              SliverPadding(
                padding: EdgeInsets.symmetric(horizontal: padding),
                sliver: SliverGrid(
                  delegate: SliverChildListDelegate(menuCards),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: crossAxisCount,
                    childAspectRatio: itemAspectRatio,
                    crossAxisSpacing: padding,
                    mainAxisSpacing: padding,
                  ),
                ),
              ),
              SliverToBoxAdapter(child: SizedBox(height: padding)),
              SliverPadding(
                padding: EdgeInsets.symmetric(horizontal: padding),
                sliver: SliverToBoxAdapter(
                  child: _orderSection(isMobile: true),
                ),
              ),
              SliverToBoxAdapter(child: SizedBox(height: padding)),
            ],
          )
        : Row(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                flex: isTablet ? 12 : 14,
                child: Column(
                  children: [
                    _topMenu(
                      title: 'Lorem Restourant',
                      subTitle: DateTime.now().toString().split(' ')[0],
                      action: _search(),
                      isMobile: false,
                    ),
                    Container(
                      height: 100,
                      padding: EdgeInsets.symmetric(
                          vertical: 24, horizontal: padding),
                      child: _categoryTabs(),
                    ),
                    Expanded(
                      child: GridView.count(
                        crossAxisCount: crossAxisCount,
                        childAspectRatio: itemAspectRatio,
                        padding: EdgeInsets.all(padding),
                        children: menuCards,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(width: padding),
              Expanded(
                flex: isTablet ? 4 : 5,
                child: _orderSection(isMobile: false),
              ),
            ],
          );
  }

  Widget _orderSection({required bool isMobile}) {
    final cartItems = ref.watch(cartProvider);
    final subtotal = ref.watch(cartSubtotalProvider);
    final tax = ref.watch(cartTaxProvider);
    final total = ref.watch(cartTotalProvider);
    final double maxMobileListHeight = Responsive.getHeight(context) *
        (Responsive.isSmallPhone(context) ? 0.35 : 0.4);

    final Widget ordersList = isMobile
        ? SizedBox(
            height: maxMobileListHeight,
            child: ListView(
              padding: EdgeInsets.zero,
              children: cartItems.map((item) => _itemOrder(item)).toList(),
            ),
          )
        : Expanded(
            child: cartItems.isEmpty
                ? Center(
                    child: Text(
                      'Cart is empty',
                      style: TextStyle(
                        color: Colors.grey[600],
                        fontSize: Responsive.getFontSize(context, 14),
                      ),
                    ),
                  )
                : ListView(
                    children:
                        cartItems.map((item) => _itemOrder(item)).toList(),
                  ),
          );

    return Column(
      children: [
        _topMenu(
          title: 'Order',
          subTitle: 'Table 8',
          action: Container(),
          isMobile: isMobile,
        ),
        const SizedBox(height: 20),
        ordersList,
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
                margin:
                    EdgeInsets.symmetric(vertical: Responsive.scaleHeight(20)),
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
                onPressed: cartItems.isEmpty
                    ? null
                    : () async {
                        // Save order to Excel
                        final order = Order(
                          id: 'ORD-${DateTime.now().millisecondsSinceEpoch}',
                          dateTime: DateTime.now(),
                          tableNumber: 'Table 8',
                          items: List.from(cartItems),
                          subtotal: subtotal,
                          tax: tax,
                          total: total,
                          status: 'Completed',
                        );
                        await ExcelService.writeOrder(order);

                        // Print bill
                        await PrintService.printBill(
                          cartItems: cartItems,
                          subtotal: subtotal,
                          tax: tax,
                          total: total,
                          tableNumber: 'Table 8',
                        );

                        // Clear cart after printing
                        ref.read(cartProvider.notifier).clearCart();

                        // Show success message
                        if (mounted) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text('Order saved and bill printed!'),
                              backgroundColor: Colors.green,
                            ),
                          );
                        }
                      },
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

  Widget _itemOrder(cartItem) {
    final isSmallPhone = Responsive.isSmallPhone(context);
    final imageSize =
        isSmallPhone ? Responsive.scaleWidth(50) : Responsive.scaleWidth(60);
    final iconSize =
        isSmallPhone ? Responsive.scaleWidth(24) : Responsive.scaleWidth(30);

    return Container(
      padding: Responsive.scaledPaddingAll(8),
      margin: EdgeInsets.only(bottom: Responsive.scaleHeight(10)),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(Responsive.scaleRadius(14)),
        color: Colors.grey[100],
        border: Border.all(color: Colors.grey[300]!, width: 1),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            height: imageSize,
            width: imageSize,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(Responsive.scaleRadius(12)),
              color: Colors.deepOrange.withOpacity(0.1),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(Responsive.scaleRadius(12)),
              child: _buildOrderImage(cartItem.menuItem.image, iconSize),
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
                    cartItem.menuItem.name,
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
                  '\$${cartItem.menuItem.price.toStringAsFixed(2)}',
                  style: TextStyle(
                    fontSize: Responsive.getFontSize(context, 14),
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                )
              ],
            ),
          ),
          SizedBox(width: Responsive.scaleWidth(8)),
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              IconButton(
                onPressed: () {
                  ref
                      .read(cartProvider.notifier)
                      .decrementQuantity(cartItem.menuItem.id);
                },
                icon: Icon(Icons.remove_circle_outline,
                    size: Responsive.scaleWidth(20)),
                color: Colors.red,
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(),
              ),
              SizedBox(width: Responsive.scaleWidth(8)),
              Text(
                '${cartItem.quantity}',
                style: TextStyle(
                  fontSize: Responsive.getFontSize(context, 16),
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
              SizedBox(width: Responsive.scaleWidth(8)),
              IconButton(
                onPressed: () {
                  ref
                      .read(cartProvider.notifier)
                      .incrementQuantity(cartItem.menuItem.id);
                },
                icon: Icon(Icons.add_circle_outline,
                    size: Responsive.scaleWidth(20)),
                color: Colors.green,
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _item(MenuItem menuItem) {
    final padding = Responsive.getPadding(context);
    final isSmallPhone = Responsive.isSmallPhone(context);
    final isMobile = Responsive.isMobile(context);
    final isTablet = Responsive.isTablet(context);

    // Responsive image height
    final imageHeight = isSmallPhone
        ? Responsive.scaleHeight(100)
        : isMobile
            ? Responsive.scaleHeight(120)
            : isTablet
                ? Responsive.scaleHeight(130)
                : Responsive.scaleHeight(140);

    // Responsive padding
    final cardPadding = isSmallPhone
        ? Responsive.scaledPaddingAll(8)
        : Responsive.scaledPaddingAll(12);

    // Responsive spacing
    final titleSpacing =
        isSmallPhone ? Responsive.scaleHeight(6) : Responsive.scaleHeight(8);

    final priceSpacing =
        isSmallPhone ? Responsive.scaleHeight(8) : Responsive.scaleHeight(12);

    return Container(
      margin: EdgeInsets.only(
        right: Responsive.scaleWidth(padding * 1.5),
        bottom: Responsive.scaleHeight(padding * 1.5),
      ),
      padding: cardPadding,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(Responsive.scaleRadius(18)),
        color: Colors.grey[50],
        border: Border.all(color: Colors.grey[300]!, width: 1),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: imageHeight,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(Responsive.scaleRadius(16)),
              color: Colors.deepOrange.withOpacity(0.1),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(Responsive.scaleRadius(16)),
              child: _buildImage(menuItem.image),
            ),
          ),
          SizedBox(height: titleSpacing),
          Flexible(
            child: Text(
              menuItem.name,
              style: TextStyle(
                color: Colors.black87,
                fontWeight: FontWeight.bold,
                fontSize: Responsive.getFontSize(context, 14),
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          SizedBox(height: priceSpacing),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Flexible(
                child: Text(
                  '\$${menuItem.price.toStringAsFixed(2)}',
                  style: TextStyle(
                    color: Colors.deepOrange,
                    fontSize: Responsive.getFontSize(context, 20),
                    fontWeight: FontWeight.bold,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              SizedBox(width: Responsive.scaleWidth(8)),
              Flexible(
                child: Text(
                  '${menuItem.stockCount} item',
                  style: TextStyle(
                    color: Colors.grey[600],
                    fontSize: Responsive.getFontSize(context, 12),
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
          SizedBox(height: Responsive.scaleHeight(12)),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: menuItem.inStock
                  ? () {
                      ref.read(cartProvider.notifier).addItem(menuItem);
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text('${menuItem.name} added to cart'),
                          duration: const Duration(seconds: 1),
                        ),
                      );
                    }
                  : null,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.deepOrange,
                foregroundColor: Colors.white,
                padding: Responsive.scaledSymmetric(
                  horizontal: 12,
                  vertical: isSmallPhone ? 8 : 10,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius:
                      BorderRadius.circular(Responsive.scaleRadius(10)),
                ),
                elevation: 0,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.add,
                    size: Responsive.scaleWidth(18),
                  ),
                  SizedBox(width: Responsive.scaleWidth(6)),
                  Text(
                    'Add Item',
                    style: TextStyle(
                      fontSize: Responsive.getFontSize(context, 12),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildImage(String imagePath) {
    final errorWidget = Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(Responsive.scaleRadius(16)),
        color: Colors.deepOrange.withOpacity(0.1),
      ),
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.fastfood_rounded,
              size: Responsive.scaleWidth(50),
              color: Colors.deepOrange,
            ),
            SizedBox(height: Responsive.scaleHeight(8)),
            Text(
              'POS',
              style: TextStyle(
                color: Colors.deepOrange,
                fontWeight: FontWeight.bold,
                fontSize: Responsive.getFontSize(context, 12),
              ),
            ),
          ],
        ),
      ),
    );

    if (imagePath.startsWith('items/') || imagePath.startsWith('assets/')) {
      // Asset image
      return Image.asset(
        imagePath,
        fit: BoxFit.cover,
        width: double.infinity,
        errorBuilder: (context, error, stackTrace) => errorWidget,
      );
    } else if (imagePath.startsWith('images/')) {
      // Local file image
      return FutureBuilder<String?>(
        future: ImageService.getImagePath(imagePath),
        builder: (context, snapshot) {
          if (snapshot.hasData && snapshot.data != null) {
            return Image.file(
              File(snapshot.data!),
              fit: BoxFit.cover,
              width: double.infinity,
              errorBuilder: (context, error, stackTrace) => errorWidget,
            );
          }
          return errorWidget;
        },
      );
    } else {
      return errorWidget;
    }
  }

  Widget _buildOrderImage(String imagePath, double iconSize) {
    if (imagePath.startsWith('items/') || imagePath.startsWith('assets/')) {
      return Image.asset(
        imagePath,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) {
          return Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(Responsive.scaleRadius(12)),
              color: Colors.deepOrange.withOpacity(0.1),
            ),
            child: Center(
              child: Icon(
                Icons.fastfood_rounded,
                size: iconSize,
                color: Colors.deepOrange,
              ),
            ),
          );
        },
      );
    } else if (imagePath.startsWith('images/')) {
      return FutureBuilder<String?>(
        future: ImageService.getImagePath(imagePath),
        builder: (context, snapshot) {
          if (snapshot.hasData && snapshot.data != null) {
            return Image.file(
              File(snapshot.data!),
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
                      size: iconSize,
                      color: Colors.deepOrange,
                    ),
                  ),
                );
              },
            );
          }
          return Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(Responsive.scaleRadius(12)),
              color: Colors.deepOrange.withOpacity(0.1),
            ),
            child: Center(
              child: Icon(
                Icons.fastfood_rounded,
                size: iconSize,
                color: Colors.deepOrange,
              ),
            ),
          );
        },
      );
    } else {
      return Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(Responsive.scaleRadius(12)),
          color: Colors.deepOrange.withOpacity(0.1),
        ),
        child: Center(
          child: Icon(
            Icons.fastfood_rounded,
            size: iconSize,
            color: Colors.deepOrange,
          ),
        ),
      );
    }
  }

  Widget _categoryTabs() {
    final selectedCategory = ref.watch(selectedCategoryProvider);
    final categories = ['All', 'Burgers', 'Noodles', 'Drinks', 'Desserts'];

    return ListView.builder(
      scrollDirection: Axis.horizontal,
      itemCount: categories.length,
      itemBuilder: (context, index) {
        final category = categories[index];
        final isSelected = selectedCategory == category;
        return GestureDetector(
          onTap: () {
            ref.read(selectedCategoryProvider.notifier).state = category;
          },
          child: _itemTab(
            icon: _getCategoryIcon(category),
            title: category,
            isActive: isSelected,
          ),
        );
      },
    );
  }

  String _getCategoryIcon(String category) {
    switch (category.toLowerCase()) {
      case 'burger':
      case 'burgers':
        return 'icons/icon-burger.png';
      case 'noodle':
      case 'noodles':
        return 'icons/icon-noodles.png';
      case 'drink':
      case 'drinks':
        return 'icons/icon-drinks.png';
      case 'dessert':
      case 'desserts':
        return 'icons/icon-desserts.png';
      default:
        return 'icons/icon-burger.png';
    }
  }

  Widget _itemTab({
    required String icon,
    required String title,
    required bool isActive,
  }) {
    final isSmallPhone = Responsive.isSmallPhone(context);
    final padding = Responsive.getPadding(context);

    IconData defaultIcon;
    switch (title.toLowerCase()) {
      case 'burger':
      case 'burgers':
        defaultIcon = Icons.lunch_dining;
        break;
      case 'noodle':
      case 'noodles':
        defaultIcon = Icons.ramen_dining;
        break;
      case 'drink':
      case 'drinks':
        defaultIcon = Icons.local_drink;
        break;
      case 'dessert':
      case 'desserts':
        defaultIcon = Icons.cake;
        break;
      default:
        defaultIcon = Icons.restaurant;
    }

    return Container(
      width: isSmallPhone ? 140 : 180,
      margin: EdgeInsets.only(right: padding * 2),
      padding: EdgeInsets.symmetric(
        vertical: isSmallPhone ? 6 : 8,
        horizontal: isSmallPhone ? 16 : 24,
      ),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: Colors.white,
        border: isActive
            ? Border.all(color: Colors.deepOrangeAccent, width: 3)
            : Border.all(color: Colors.grey[300]!, width: 1),
      ),
      child: Row(
        children: [
          Image.asset(
            icon,
            width: 38,
            errorBuilder: (context, error, stackTrace) {
              return Icon(
                defaultIcon,
                size: 38,
                color: isActive ? Colors.deepOrange : Colors.black87,
              );
            },
          ),
          SizedBox(width: isSmallPhone ? 6 : 8),
          Text(
            title,
            style: TextStyle(
              fontSize: isSmallPhone ? 12 : 14,
              color: Colors.black87,
              fontWeight: FontWeight.bold,
            ),
          )
        ],
      ),
    );
  }

  Widget _topMenu({
    required String title,
    required String subTitle,
    required Widget action,
    required bool isMobile,
  }) {
    return isMobile
        ? Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: TextStyle(
                  color: Colors.black87,
                  fontSize: Responsive.getFontSize(context, 20),
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: Responsive.scaleHeight(6)),
              Text(
                subTitle,
                style: TextStyle(
                  color: Colors.grey[600],
                  fontSize: Responsive.getFontSize(context, 10),
                ),
              ),
              SizedBox(height: Responsive.scaleHeight(12)),
              action,
            ],
          )
        : Row(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      color: Colors.black87,
                      fontSize: Responsive.getFontSize(context, 20),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: Responsive.scaleHeight(6)),
                  Text(
                    subTitle,
                    style: TextStyle(
                      color: Colors.grey[600],
                      fontSize: Responsive.getFontSize(context, 10),
                    ),
                  ),
                ],
              ),
              Expanded(flex: 1, child: Container(width: double.infinity)),
              Expanded(flex: 5, child: action),
            ],
          );
  }

  Widget _search() {
    return Container(
      padding: Responsive.scaledSymmetric(horizontal: 20),
      width: double.infinity,
      height: Responsive.scaleHeight(40),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(Responsive.scaleRadius(18)),
        color: Colors.grey[100],
        border: Border.all(color: Colors.grey[300]!, width: 1),
      ),
      child: Row(
        children: [
          Icon(
            Icons.search,
            color: Colors.grey[600],
          ),
          SizedBox(width: Responsive.scaleWidth(10)),
          Expanded(
            child: TextField(
              onChanged: (value) {
                ref.read(searchQueryProvider.notifier).state = value;
              },
              decoration: InputDecoration(
                hintText: 'Search menu here...',
                hintStyle: TextStyle(
                  color: Colors.grey[600],
                  fontSize: Responsive.getFontSize(context, 11),
                ),
                border: InputBorder.none,
              ),
            ),
          )
        ],
      ),
    );
  }
}
