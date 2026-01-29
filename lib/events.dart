import 'package:flutter/material.dart';
import 'package:flutter_pos_app/utils/responsive.dart';

class EventsPage extends StatefulWidget {
  const EventsPage({Key? key}) : super(key: key);

  @override
  State<EventsPage> createState() => _EventsPageState();
}

class _EventsPageState extends State<EventsPage> {
  final List<Map<String, dynamic>> events = [
    {
      'id': 1,
      'title': 'Summer Food Festival',
      'date': 'June 15, 2024',
      'time': '10:00 AM - 8:00 PM',
      'location': 'Central Park',
      'description':
          'Join us for a delightful summer food festival featuring local restaurants and food vendors.',
      'attendees': 250,
      'status': 'Upcoming',
      'category': 'Festival',
    },
    {
      'id': 2,
      'title': 'Chef\'s Special Cooking Class',
      'date': 'June 20, 2024',
      'time': '2:00 PM - 4:00 PM',
      'location': 'Main Kitchen',
      'description':
          'Learn to cook signature dishes from our head chef in this exclusive cooking class.',
      'attendees': 30,
      'status': 'Open',
      'category': 'Workshop',
    },
    {
      'id': 3,
      'title': 'Wine & Dine Night',
      'date': 'June 25, 2024',
      'time': '7:00 PM - 11:00 PM',
      'location': 'Restaurant Main Hall',
      'description':
          'An elegant evening of fine wines paired with exquisite cuisine.',
      'attendees': 80,
      'status': 'Almost Full',
      'category': 'Dinner',
    },
    {
      'id': 4,
      'title': 'Kids Cooking Workshop',
      'date': 'July 1, 2024',
      'time': '11:00 AM - 1:00 PM',
      'location': 'Main Kitchen',
      'description':
          'Fun and educational cooking session for kids aged 8-14. Learn to make pizza and desserts!',
      'attendees': 20,
      'status': 'Open',
      'category': 'Workshop',
    },
    {
      'id': 5,
      'title': 'BBQ & Live Music',
      'date': 'July 10, 2024',
      'time': '5:00 PM - 10:00 PM',
      'location': 'Outdoor Patio',
      'description':
          'Enjoy delicious BBQ while listening to live acoustic music under the stars.',
      'attendees': 150,
      'status': 'Upcoming',
      'category': 'Entertainment',
    },
    {
      'id': 6,
      'title': 'Vegan Food Tasting',
      'date': 'July 15, 2024',
      'time': '12:00 PM - 3:00 PM',
      'location': 'Restaurant Main Hall',
      'description':
          'Discover amazing plant-based dishes and learn about vegan cuisine.',
      'attendees': 45,
      'status': 'Open',
      'category': 'Tasting',
    },
  ];

  String selectedCategory = 'All';
  final List<String> categories = [
    'All',
    'Festival',
    'Workshop',
    'Dinner',
    'Entertainment',
    'Tasting'
  ];

  @override
  Widget build(BuildContext context) {
    final filteredEvents = selectedCategory == 'All'
        ? events
        : events
            .where((event) => event['category'] == selectedCategory)
            .toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _topMenu(),
        const SizedBox(height: 20),
        _categoryFilter(),
        const SizedBox(height: 20),
        Expanded(
          child: LayoutBuilder(
            builder: (context, constraints) {
              final isMobile = Responsive.isMobile(context);
              final isTablet = Responsive.isTablet(context);
              final crossAxisCount = Responsive.getGridColumns(context);

              return GridView.builder(
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: crossAxisCount,
                  childAspectRatio: isMobile ? 1.3 : (isTablet ? 1.2 : 1.1),
                  crossAxisSpacing: Responsive.getPadding(context) * 1.5,
                  mainAxisSpacing: Responsive.getPadding(context) * 1.5,
                ),
                itemCount: filteredEvents.length,
                itemBuilder: (context, index) {
                  return _eventCard(filteredEvents[index]);
                },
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
              'Events & Activities',
              style: TextStyle(
                color: Colors.black87,
                fontSize: Responsive.getFontSize(context, 24),
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: Responsive.scaleHeight(6)),
            Text(
              'Upcoming restaurant events and special occasions',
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
            'Create Event',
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

  Widget _categoryFilter() {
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

  Widget _eventCard(Map<String, dynamic> event) {
    Color statusColor;
    switch (event['status']) {
      case 'Open':
        statusColor = Colors.green;
        break;
      case 'Almost Full':
        statusColor = Colors.orange;
        break;
      case 'Upcoming':
        statusColor = Colors.blue;
        break;
      default:
        statusColor = Colors.grey;
    }

    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(Responsive.scaleRadius(16)),
        color: Colors.white,
        border: Border.all(color: Colors.grey[300]!, width: 1),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            spreadRadius: 1,
            blurRadius: 5,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Padding(
        padding: Responsive.scaledPaddingAll(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  padding:
                      Responsive.scaledSymmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    borderRadius:
                        BorderRadius.circular(Responsive.scaleRadius(20)),
                    color: Colors.deepOrange.withOpacity(0.1),
                  ),
                  child: Text(
                    event['category'],
                    style: TextStyle(
                      color: Colors.deepOrange,
                      fontSize: Responsive.getFontSize(context, 10),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                Container(
                  padding:
                      Responsive.scaledSymmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    borderRadius:
                        BorderRadius.circular(Responsive.scaleRadius(12)),
                    color: statusColor.withOpacity(0.1),
                  ),
                  child: Text(
                    event['status'],
                    style: TextStyle(
                      color: statusColor,
                      fontSize: Responsive.getFontSize(context, 10),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: Responsive.scaleHeight(12)),
            Text(
              event['title'],
              style: TextStyle(
                color: Colors.black87,
                fontSize: Responsive.getFontSize(context, 16),
                fontWeight: FontWeight.bold,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            SizedBox(height: Responsive.scaleHeight(8)),
            Row(
              children: [
                Icon(Icons.calendar_today,
                    size: Responsive.scaleWidth(14), color: Colors.grey[600]),
                SizedBox(width: Responsive.scaleWidth(6)),
                Text(
                  event['date'],
                  style: TextStyle(
                    color: Colors.grey[700],
                    fontSize: Responsive.getFontSize(context, 11),
                  ),
                ),
              ],
            ),
            SizedBox(height: Responsive.scaleHeight(6)),
            Row(
              children: [
                Icon(Icons.access_time,
                    size: Responsive.scaleWidth(14), color: Colors.grey[600]),
                SizedBox(width: Responsive.scaleWidth(6)),
                Text(
                  event['time'],
                  style: TextStyle(
                    color: Colors.grey[700],
                    fontSize: Responsive.getFontSize(context, 11),
                  ),
                ),
              ],
            ),
            SizedBox(height: Responsive.scaleHeight(6)),
            Row(
              children: [
                Icon(Icons.location_on,
                    size: Responsive.scaleWidth(14), color: Colors.grey[600]),
                SizedBox(width: Responsive.scaleWidth(6)),
                Expanded(
                  child: Text(
                    event['location'],
                    style: TextStyle(
                      color: Colors.grey[700],
                      fontSize: Responsive.getFontSize(context, 11),
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
            SizedBox(height: Responsive.scaleHeight(10)),
            Text(
              event['description'],
              style: TextStyle(
                color: Colors.grey[600],
                fontSize: Responsive.getFontSize(context, 11),
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            const Spacer(),
            const Divider(),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Icon(Icons.people,
                        size: Responsive.scaleWidth(16),
                        color: Colors.grey[600]),
                    SizedBox(width: Responsive.scaleWidth(6)),
                    Text(
                      '${event['attendees']} attendees',
                      style: TextStyle(
                        color: Colors.grey[700],
                        fontSize: Responsive.getFontSize(context, 11),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
                IconButton(
                  onPressed: () {},
                  icon: Icon(Icons.arrow_forward_ios,
                      size: Responsive.scaleWidth(14)),
                  color: Colors.deepOrange,
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
