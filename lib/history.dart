import 'package:flutter/material.dart';
import 'package:flutter_pos_app/utils/responsive.dart';

class HistoryPage extends StatefulWidget {
  const HistoryPage({Key? key}) : super(key: key);

  @override
  State<HistoryPage> createState() => _HistoryPageState();
}

class _HistoryPageState extends State<HistoryPage> {
  final List<Map<String, dynamic>> orders = [
    {
      'id': '#ORD-001',
      'date': 'Oct 1, 2025',
      'time': '10:30 AM',
      'table': 'Table 5',
      'items': 3,
      'total': 45.97,
      'status': 'Completed',
      'paymentMethod': 'Cash',
      'customer': 'John Doe',
    },
    {
      'id': '#ORD-002',
      'date': 'Oct 1, 2025',
      'time': '11:15 AM',
      'table': 'Table 3',
      'items': 5,
      'total': 78.50,
      'status': 'Completed',
      'paymentMethod': 'Card',
      'customer': 'Sarah Smith',
    },
    {
      'id': '#ORD-003',
      'date': 'Oct 1, 2025',
      'time': '12:00 PM',
      'table': 'Table 8',
      'items': 2,
      'total': 32.98,
      'status': 'Completed',
      'paymentMethod': 'Card',
      'customer': 'Mike Johnson',
    },
    {
      'id': '#ORD-004',
      'date': 'Oct 1, 2025',
      'time': '12:45 PM',
      'table': 'Table 2',
      'items': 4,
      'total': 56.75,
      'status': 'Cancelled',
      'paymentMethod': 'Cash',
      'customer': 'Emily Davis',
    },
    {
      'id': '#ORD-005',
      'date': 'Oct 1, 2025',
      'time': '1:30 PM',
      'table': 'Table 10',
      'items': 6,
      'total': 98.40,
      'status': 'Completed',
      'paymentMethod': 'Card',
      'customer': 'David Wilson',
    },
    {
      'id': '#ORD-006',
      'date': 'Oct 1, 2025',
      'time': '2:15 PM',
      'table': 'Table 7',
      'items': 3,
      'total': 41.25,
      'status': 'Completed',
      'paymentMethod': 'Digital Wallet',
      'customer': 'Lisa Anderson',
    },
    {
      'id': '#ORD-007',
      'date': 'Oct 1, 2025',
      'time': '3:00 PM',
      'table': 'Table 1',
      'items': 4,
      'total': 67.89,
      'status': 'Completed',
      'paymentMethod': 'Card',
      'customer': 'Robert Taylor',
    },
    {
      'id': '#ORD-008',
      'date': 'Oct 1, 2025',
      'time': '3:45 PM',
      'table': 'Table 6',
      'items': 2,
      'total': 28.50,
      'status': 'Completed',
      'paymentMethod': 'Cash',
      'customer': 'Jennifer Brown',
    },
  ];

  String selectedFilter = 'All';
  final List<String> filters = ['All', 'Completed', 'Cancelled'];

  @override
  Widget build(BuildContext context) {
    final filteredOrders = selectedFilter == 'All'
        ? orders
        : orders.where((order) => order['status'] == selectedFilter).toList();

    final totalRevenue = orders
        .where((o) => o['status'] == 'Completed')
        .fold<double>(0.0, (sum, order) {
      final total = order['total'];
      if (total == null) return sum;
      return sum + (total as num).toDouble();
    });
    final totalOrders = orders.length;
    final completedOrders =
        orders.where((o) => o['status'] == 'Completed').length;
    final cancelledOrders =
        orders.where((o) => o['status'] == 'Cancelled').length;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _topMenu(),
        const SizedBox(height: 20),
        _statsCards(
            totalRevenue, totalOrders, completedOrders, cancelledOrders),
        const SizedBox(height: 20),
        _filterTabs(),
        const SizedBox(height: 20),
        Expanded(
          child: LayoutBuilder(
            builder: (context, constraints) {
              final isMobile = Responsive.isMobile(context);

              if (isMobile) {
                return ListView.builder(
                  itemCount: filteredOrders.length,
                  itemBuilder: (context, index) {
                    return _orderCardMobile(filteredOrders[index]);
                  },
                );
              }

              return Column(
                children: [
                  _tableHeader(),
                  const SizedBox(height: 10),
                  Expanded(
                    child: ListView.builder(
                      itemCount: filteredOrders.length,
                      itemBuilder: (context, index) {
                        return _orderCard(filteredOrders[index]);
                      },
                    ),
                  ),
                ],
              );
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
            Text(
              'Order History',
              style: TextStyle(
                color: Colors.black87,
                fontSize: Responsive.getFontSize(context, 24),
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: Responsive.scaleHeight(6)),
            Text(
              'View and manage past orders',
              style: TextStyle(
                color: Colors.grey[600],
                fontSize: Responsive.getFontSize(context, 12),
              ),
            ),
          ],
        ),
        Row(
          children: [
            OutlinedButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.download, size: 18),
              label: Text(
                'Export',
                style: TextStyle(
                  fontSize: Responsive.getFontSize(context, 13),
                  fontWeight: FontWeight.w600,
                ),
              ),
              style: OutlinedButton.styleFrom(
                foregroundColor: Colors.black87,
                side: BorderSide(color: Colors.grey[300]!),
                padding:
                    Responsive.scaledSymmetric(horizontal: 20, vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius:
                      BorderRadius.circular(Responsive.scaleRadius(10)),
                ),
              ),
            ),
            SizedBox(width: Responsive.scaleWidth(12)),
            ElevatedButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.print, size: 18),
              label: Text(
                'Print Report',
                style: TextStyle(
                  fontSize: Responsive.getFontSize(context, 13),
                  fontWeight: FontWeight.w600,
                ),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.deepOrange,
                foregroundColor: Colors.white,
                padding:
                    Responsive.scaledSymmetric(horizontal: 20, vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius:
                      BorderRadius.circular(Responsive.scaleRadius(10)),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _statsCards(double revenue, int total, int completed, int cancelled) {
    final isMobile = Responsive.isMobile(context);

    if (isMobile) {
      return Column(
        children: [
          Row(
            children: [
              Expanded(
                child: _statCard(
                    'Total Revenue',
                    '\$${revenue.toStringAsFixed(2)}',
                    Icons.attach_money,
                    Colors.green),
              ),
              SizedBox(width: Responsive.scaleWidth(12)),
              Expanded(
                child: _statCard(
                    'Total Orders', '$total', Icons.shopping_bag, Colors.blue),
              ),
            ],
          ),
          SizedBox(height: Responsive.scaleHeight(12)),
          Row(
            children: [
              Expanded(
                child: _statCard('Completed', '$completed', Icons.check_circle,
                    Colors.orange),
              ),
              SizedBox(width: Responsive.scaleWidth(12)),
              Expanded(
                child: _statCard(
                    'Cancelled', '$cancelled', Icons.cancel, Colors.red),
              ),
            ],
          ),
        ],
      );
    }

    return Row(
      children: [
        Expanded(
          child: _statCard('Total Revenue', '\$${revenue.toStringAsFixed(2)}',
              Icons.attach_money, Colors.green),
        ),
        SizedBox(width: Responsive.scaleWidth(12)),
        Expanded(
          child: _statCard(
              'Total Orders', '$total', Icons.shopping_bag, Colors.blue),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _statCard(
              'Completed', '$completed', Icons.check_circle, Colors.orange),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _statCard('Cancelled', '$cancelled', Icons.cancel, Colors.red),
        ),
      ],
    );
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

  Widget _filterTabs() {
    return Container(
      height: Responsive.scaleHeight(45),
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: filters.length,
        itemBuilder: (context, index) {
          final filter = filters[index];
          final isSelected = selectedFilter == filter;
          return GestureDetector(
            onTap: () {
              setState(() {
                selectedFilter = filter;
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
                  filter,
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

  Widget _tableHeader() {
    return Container(
      padding: Responsive.scaledSymmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(Responsive.scaleRadius(10)),
      ),
      child: Row(
        children: [
          Expanded(flex: 2, child: _headerText('Order ID')),
          Expanded(flex: 2, child: _headerText('Customer')),
          Expanded(flex: 2, child: _headerText('Date & Time')),
          Expanded(flex: 1, child: _headerText('Table')),
          Expanded(flex: 1, child: _headerText('Items')),
          Expanded(flex: 1, child: _headerText('Total')),
          Expanded(flex: 2, child: _headerText('Payment')),
          Expanded(flex: 1, child: _headerText('Status')),
          Expanded(flex: 1, child: _headerText('Action')),
        ],
      ),
    );
  }

  Widget _headerText(String text) {
    return Text(
      text,
      style: TextStyle(
        fontSize: Responsive.getFontSize(context, 12),
        fontWeight: FontWeight.bold,
        color: Colors.black87,
      ),
    );
  }

  Widget _orderCard(Map<String, dynamic> order) {
    final statusColor =
        order['status'] == 'Completed' ? Colors.green : Colors.red;

    return Container(
      margin: EdgeInsets.only(bottom: Responsive.scaleHeight(8)),
      padding: Responsive.scaledPaddingAll(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(Responsive.scaleRadius(10)),
        color: Colors.white,
        border: Border.all(color: Colors.grey[300]!, width: 1),
      ),
      child: Row(
        children: [
          Expanded(
            flex: 2,
            child: Text(
              order['id'],
              style: TextStyle(
                fontSize: Responsive.getFontSize(context, 13),
                fontWeight: FontWeight.bold,
                color: Colors.deepOrange,
              ),
            ),
          ),
          Expanded(
            flex: 2,
            child: Text(
              order['customer'],
              style: TextStyle(
                fontSize: Responsive.getFontSize(context, 13),
                color: Colors.black87,
              ),
            ),
          ),
          Expanded(
            flex: 2,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  order['date'],
                  style: TextStyle(
                      fontSize: Responsive.getFontSize(context, 12),
                      color: Colors.black87),
                ),
                Text(
                  order['time'],
                  style: TextStyle(
                    fontSize: Responsive.getFontSize(context, 11),
                    color: Colors.grey[600],
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            flex: 1,
            child: Text(
              order['table'],
              style: TextStyle(
                fontSize: Responsive.getFontSize(context, 13),
                color: Colors.black87,
              ),
            ),
          ),
          Expanded(
            flex: 1,
            child: Text(
              '${order['items']}',
              style: TextStyle(
                fontSize: Responsive.getFontSize(context, 13),
                color: Colors.black87,
              ),
            ),
          ),
          Expanded(
            flex: 1,
            child: Text(
              '\$${order['total'].toStringAsFixed(2)}',
              style: TextStyle(
                fontSize: Responsive.getFontSize(context, 14),
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
          ),
          Expanded(
            flex: 2,
            child: Row(
              children: [
                Icon(
                  order['paymentMethod'] == 'Cash'
                      ? Icons.money
                      : order['paymentMethod'] == 'Card'
                          ? Icons.credit_card
                          : Icons.account_balance_wallet,
                  size: Responsive.scaleWidth(16),
                  color: Colors.grey[600],
                ),
                SizedBox(width: Responsive.scaleWidth(6)),
                Text(
                  order['paymentMethod'],
                  style: TextStyle(
                    fontSize: Responsive.getFontSize(context, 12),
                    color: Colors.grey[700],
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            flex: 1,
            child: Container(
              padding: Responsive.scaledSymmetric(horizontal: 10, vertical: 6),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(Responsive.scaleRadius(8)),
                color: statusColor.withOpacity(0.1),
              ),
              child: Text(
                order['status'],
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: Responsive.getFontSize(context, 11),
                  fontWeight: FontWeight.bold,
                  color: statusColor,
                ),
              ),
            ),
          ),
          Expanded(
            flex: 1,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(
                  onPressed: () {},
                  icon: Icon(Icons.visibility, size: Responsive.scaleWidth(18)),
                  color: Colors.blue,
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(),
                ),
                SizedBox(width: Responsive.scaleWidth(8)),
                IconButton(
                  onPressed: () {},
                  icon: Icon(Icons.print, size: Responsive.scaleWidth(18)),
                  color: Colors.deepOrange,
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _orderCardMobile(Map<String, dynamic> order) {
    final statusColor =
        order['status'] == 'Completed' ? Colors.green : Colors.red;

    return Container(
      margin: EdgeInsets.only(bottom: Responsive.scaleHeight(12)),
      padding: Responsive.scaledPaddingAll(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(Responsive.scaleRadius(12)),
        color: Colors.white,
        border: Border.all(color: Colors.grey[300]!, width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                order['id'],
                style: TextStyle(
                  fontSize: Responsive.getFontSize(context, 16),
                  fontWeight: FontWeight.bold,
                  color: Colors.deepOrange,
                ),
              ),
              Container(
                padding:
                    Responsive.scaledSymmetric(horizontal: 10, vertical: 6),
                decoration: BoxDecoration(
                  borderRadius:
                      BorderRadius.circular(Responsive.scaleRadius(8)),
                  color: statusColor.withOpacity(0.1),
                ),
                child: Text(
                  order['status'],
                  style: TextStyle(
                    fontSize: Responsive.getFontSize(context, 12),
                    fontWeight: FontWeight.bold,
                    color: statusColor,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: Responsive.scaleHeight(12)),
          Row(
            children: [
              Icon(Icons.person,
                  size: Responsive.scaleWidth(16), color: Colors.grey[600]),
              SizedBox(width: Responsive.scaleWidth(6)),
              Expanded(
                child: Text(
                  order['customer'],
                  style: TextStyle(
                    fontSize: Responsive.getFontSize(context, 14),
                    color: Colors.black87,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: Responsive.scaleHeight(8)),
          Row(
            children: [
              Icon(Icons.calendar_today,
                  size: Responsive.scaleWidth(16), color: Colors.grey[600]),
              SizedBox(width: Responsive.scaleWidth(6)),
              Text(
                '${order['date']} ${order['time']}',
                style: TextStyle(
                  fontSize: Responsive.getFontSize(context, 12),
                  color: Colors.grey[700],
                ),
              ),
              SizedBox(width: Responsive.scaleWidth(16)),
              Icon(Icons.table_restaurant,
                  size: Responsive.scaleWidth(16), color: Colors.grey[600]),
              SizedBox(width: Responsive.scaleWidth(6)),
              Text(
                order['table'],
                style: TextStyle(
                  fontSize: Responsive.getFontSize(context, 12),
                  color: Colors.grey[700],
                ),
              ),
            ],
          ),
          SizedBox(height: Responsive.scaleHeight(12)),
          const Divider(),
          SizedBox(height: Responsive.scaleHeight(12)),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Items: ${order['items']}',
                    style: TextStyle(
                      fontSize: Responsive.getFontSize(context, 12),
                      color: Colors.grey[600],
                    ),
                  ),
                  SizedBox(height: Responsive.scaleHeight(4)),
                  Row(
                    children: [
                      Icon(
                        order['paymentMethod'] == 'Cash'
                            ? Icons.money
                            : order['paymentMethod'] == 'Card'
                                ? Icons.credit_card
                                : Icons.account_balance_wallet,
                        size: Responsive.scaleWidth(14),
                        color: Colors.grey[600],
                      ),
                      SizedBox(width: Responsive.scaleWidth(6)),
                      Text(
                        order['paymentMethod'],
                        style: TextStyle(
                          fontSize: Responsive.getFontSize(context, 12),
                          color: Colors.grey[700],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    '\$${order['total'].toStringAsFixed(2)}',
                    style: TextStyle(
                      fontSize: Responsive.getFontSize(context, 20),
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  SizedBox(height: Responsive.scaleHeight(8)),
                  Row(
                    children: [
                      IconButton(
                        onPressed: () {},
                        icon: Icon(Icons.visibility,
                            size: Responsive.scaleWidth(18)),
                        color: Colors.blue,
                        padding: EdgeInsets.zero,
                        constraints: const BoxConstraints(),
                      ),
                      SizedBox(width: Responsive.scaleWidth(8)),
                      IconButton(
                        onPressed: () {},
                        icon:
                            Icon(Icons.print, size: Responsive.scaleWidth(18)),
                        color: Colors.deepOrange,
                        padding: EdgeInsets.zero,
                        constraints: const BoxConstraints(),
                      ),
                    ],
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
