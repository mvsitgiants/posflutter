import 'package:flutter/material.dart';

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
        .fold(0.0, (sum, order) => sum + order['total']);
    final totalOrders = orders.length;
    final completedOrders = orders.where((o) => o['status'] == 'Completed').length;
    final cancelledOrders = orders.where((o) => o['status'] == 'Cancelled').length;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _topMenu(),
        const SizedBox(height: 20),
        _statsCards(totalRevenue, totalOrders, completedOrders, cancelledOrders),
        const SizedBox(height: 20),
        _filterTabs(),
        const SizedBox(height: 20),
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
  }

  Widget _topMenu() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Order History',
              style: TextStyle(
                color: Colors.black87,
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              'View and manage past orders',
              style: TextStyle(
                color: Colors.grey[600],
                fontSize: 12,
              ),
            ),
          ],
        ),
        Row(
          children: [
            OutlinedButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.download, size: 18),
              label: const Text('Export'),
              style: OutlinedButton.styleFrom(
                primary: Colors.black87,
                side: BorderSide(color: Colors.grey[300]!),
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
            const SizedBox(width: 12),
            ElevatedButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.print, size: 18),
              label: const Text('Print Report'),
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
        ),
      ],
    );
  }

  Widget _statsCards(double revenue, int total, int completed, int cancelled) {
    return Row(
      children: [
        Expanded(
          child: _statCard('Total Revenue', '\$${revenue.toStringAsFixed(2)}', Icons.attach_money, Colors.green),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _statCard('Total Orders', '$total', Icons.shopping_bag, Colors.blue),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _statCard('Completed', '$completed', Icons.check_circle, Colors.orange),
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

  Widget _filterTabs() {
    return Container(
      height: 45,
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
                  filter,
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

  Widget _tableHeader() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(10),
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
      style: const TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.bold,
        color: Colors.black87,
      ),
    );
  }

  Widget _orderCard(Map<String, dynamic> order) {
    final statusColor = order['status'] == 'Completed' ? Colors.green : Colors.red;

    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: Colors.white,
        border: Border.all(color: Colors.grey[300]!, width: 1),
      ),
      child: Row(
        children: [
          Expanded(
            flex: 2,
            child: Text(
              order['id'],
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.bold,
                color: Colors.deepOrange,
              ),
            ),
          ),
          Expanded(
            flex: 2,
            child: Text(
              order['customer'],
              style: const TextStyle(fontSize: 13, color: Colors.black87),
            ),
          ),
          Expanded(
            flex: 2,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  order['date'],
                  style: const TextStyle(fontSize: 12, color: Colors.black87),
                ),
                Text(
                  order['time'],
                  style: TextStyle(fontSize: 11, color: Colors.grey[600]),
                ),
              ],
            ),
          ),
          Expanded(
            flex: 1,
            child: Text(
              order['table'],
              style: const TextStyle(fontSize: 13, color: Colors.black87),
            ),
          ),
          Expanded(
            flex: 1,
            child: Text(
              '${order['items']}',
              style: const TextStyle(fontSize: 13, color: Colors.black87),
            ),
          ),
          Expanded(
            flex: 1,
            child: Text(
              '\$${order['total'].toStringAsFixed(2)}',
              style: const TextStyle(
                fontSize: 14,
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
                  size: 16,
                  color: Colors.grey[600],
                ),
                const SizedBox(width: 6),
                Text(
                  order['paymentMethod'],
                  style: TextStyle(fontSize: 12, color: Colors.grey[700]),
                ),
              ],
            ),
          ),
          Expanded(
            flex: 1,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                color: statusColor.withOpacity(0.1),
              ),
              child: Text(
                order['status'],
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 11,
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
                  icon: const Icon(Icons.visibility, size: 18),
                  color: Colors.blue,
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(),
                ),
                const SizedBox(width: 8),
                IconButton(
                  onPressed: () {},
                  icon: const Icon(Icons.print, size: 18),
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
} 