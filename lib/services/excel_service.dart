import 'dart:io';
import 'dart:convert';
import 'dart:typed_data';
import 'package:excel/excel.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as path;
import 'package:crypto/crypto.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/menu_item.dart';
import '../models/order.dart';
import '../models/user.dart';
import '../models/cart_item.dart';

class ExcelService {
  static const String fileName = 'pos_data.xlsx';
  static const String webStorageKey = 'pos_excel_data';
  static Excel? _excel;
  static File? _excelFile;

  // Web: Get Excel bytes from localStorage
  static Future<Uint8List?> _getExcelBytesFromWeb() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final base64Data = prefs.getString(webStorageKey);
      if (base64Data != null) {
        return base64Decode(base64Data);
      }
    } catch (e) {
      print('Error reading Excel from web storage: $e');
    }
    return null;
  }

  // Web: Save Excel bytes to localStorage
  static Future<void> _saveExcelBytesToWeb(Uint8List bytes) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final base64Data = base64Encode(bytes);
      await prefs.setString(webStorageKey, base64Data);
    } catch (e) {
      print('Error saving Excel to web storage: $e');
    }
  }

  // Desktop/Mobile: Get Excel file
  static Future<File> getExcelFile() async {
    if (kIsWeb) {
      throw UnsupportedError('getExcelFile() not supported on web');
    }

    if (_excelFile != null && await _excelFile!.exists()) {
      return _excelFile!;
    }

    final appDir = await getApplicationDocumentsDirectory();
    final file = File(path.join(appDir.path, fileName));
    _excelFile = file;
    return file;
  }

  static Future<void> initExcelFile() async {
    if (kIsWeb) {
      // Web: Load from localStorage
      final bytes = await _getExcelBytesFromWeb();
      if (bytes != null && bytes.isNotEmpty) {
        _excel = Excel.decodeBytes(bytes);
      } else {
        _excel = Excel.createExcel();
        _excel!.delete('Sheet1'); // Delete default sheet

        // Sheets are created automatically when accessed
        // Add headers (this will create the sheets)
        _addMenuHeaders();
        _addOrderHeaders();
        _addSettingsHeaders();
        _addUserHeaders();

        await saveExcelFile();
      }
    } else {
      // Desktop/Mobile: Load from file system
      final file = await getExcelFile();

      if (await file.exists()) {
        final bytes = await file.readAsBytes();
        _excel = Excel.decodeBytes(bytes);
      } else {
        _excel = Excel.createExcel();
        _excel!.delete('Sheet1'); // Delete default sheet

        // Sheets are created automatically when accessed
        // Add headers (this will create the sheets)
        _addMenuHeaders();
        _addOrderHeaders();
        _addSettingsHeaders();
        _addUserHeaders();

        await saveExcelFile();
      }
    }
  }

  static void _addMenuHeaders() {
    final sheet = _excel!['Menu'];
    sheet.appendRow([
      'id',
      'name',
      'category',
      'price',
      'image',
      'description',
      'inStock',
      'preparationTime',
      'calories',
      'stockCount'
    ]);
  }

  static void _addOrderHeaders() {
    final sheet = _excel!['Orders'];
    sheet.appendRow([
      'id',
      'dateTime',
      'tableNumber',
      'items',
      'subtotal',
      'tax',
      'total',
      'status',
      'customerName',
      'paymentMethod'
    ]);
  }

  static void _addSettingsHeaders() {
    final sheet = _excel!['Settings'];
    sheet.appendRow(['key', 'value']);
  }

  static void _addUserHeaders() {
    final sheet = _excel!['Users'];
    sheet.appendRow(
        ['id', 'username', 'email', 'passwordHash', 'role', 'createdAt']);
  }

  static Future<void> saveExcelFile() async {
    if (_excel == null) return;
    final bytes = _excel!.encode();
    if (bytes != null) {
      final uint8Bytes = Uint8List.fromList(bytes);
      if (kIsWeb) {
        // Web: Save to localStorage
        await _saveExcelBytesToWeb(uint8Bytes);
      } else {
        // Desktop/Mobile: Save to file system
        final file = await getExcelFile();
        await file.writeAsBytes(uint8Bytes);
      }
    }
  }

  // Menu Items
  static Future<List<MenuItem>> readMenuItems() async {
    await initExcelFile();
    if (!_excel!.sheets.keys.contains('Menu')) {
      return [];
    }
    final sheet = _excel!['Menu'];
    final items = <MenuItem>[];

    for (var row in sheet.rows.skip(1)) {
      if (row.isEmpty || row[0]?.value == null) continue;

      try {
        items.add(MenuItem(
          id: (row[0]?.value as num?)?.toInt() ?? 0,
          name: row[1]?.value?.toString() ?? '',
          category: row[2]?.value?.toString() ?? '',
          price: (row[3]?.value as num?)?.toDouble() ?? 0.0,
          image: row[4]?.value?.toString() ?? '',
          description: row[5]?.value?.toString(),
          inStock: row[6]?.value?.toString().toLowerCase() == 'true',
          preparationTime: row[7]?.value?.toString(),
          calories: (row[8]?.value as num?)?.toInt(),
          stockCount: (row[9]?.value as num?)?.toInt() ?? 0,
        ));
      } catch (e) {
        continue;
      }
    }

    return items;
  }

  static Future<void> writeMenuItems(List<MenuItem> items) async {
    await initExcelFile();
    if (!_excel!.sheets.keys.contains('Menu')) {
      _addMenuHeaders();
    }
    final sheet = _excel!['Menu'];

    // Clear existing data (keep header)
    while (sheet.maxRows > 1) {
      sheet.removeRow(1);
    }

    for (var item in items) {
      sheet.appendRow([
        item.id,
        item.name,
        item.category,
        item.price,
        item.image,
        item.description ?? '',
        item.inStock,
        item.preparationTime ?? '',
        item.calories ?? '',
        item.stockCount,
      ]);
    }

    await saveExcelFile();
  }

  // Orders
  static Future<List<Order>> readOrders() async {
    await initExcelFile();
    if (!_excel!.sheets.keys.contains('Orders')) {
      return [];
    }
    final sheet = _excel!['Orders'];
    final orders = <Order>[];

    for (var row in sheet.rows.skip(1)) {
      if (row.isEmpty || row[0]?.value == null) continue;

      try {
        final itemsJson = jsonDecode(row[3]?.value?.toString() ?? '[]');
        final items = (itemsJson as List)
            .map((item) => CartItem.fromJson(item as Map<String, dynamic>))
            .toList();

        orders.add(Order(
          id: row[0]?.value?.toString() ?? '',
          dateTime: DateTime.parse(
              row[1]?.value?.toString() ?? DateTime.now().toIso8601String()),
          tableNumber: row[2]?.value?.toString() ?? '',
          items: items,
          subtotal: (row[4]?.value as num?)?.toDouble() ?? 0.0,
          tax: (row[5]?.value as num?)?.toDouble() ?? 0.0,
          total: (row[6]?.value as num?)?.toDouble() ?? 0.0,
          status: row[7]?.value?.toString() ?? 'Completed',
          customerName: row[8]?.value?.toString(),
          paymentMethod: row[9]?.value?.toString(),
        ));
      } catch (e) {
        continue;
      }
    }

    return orders;
  }

  static Future<void> writeOrder(Order order) async {
    await initExcelFile();
    if (!_excel!.sheets.keys.contains('Orders')) {
      _addOrderHeaders();
    }
    final sheet = _excel!['Orders'];

    sheet.appendRow([
      order.id,
      order.dateTime.toIso8601String(),
      order.tableNumber,
      jsonEncode(order.items.map((item) => item.toJson()).toList()),
      order.subtotal,
      order.tax,
      order.total,
      order.status,
      order.customerName ?? '',
      order.paymentMethod ?? '',
    ]);

    await saveExcelFile();
  }

  // Settings
  static Future<Map<String, String>> readSettings() async {
    await initExcelFile();
    if (!_excel!.sheets.keys.contains('Settings')) {
      return {};
    }
    final sheet = _excel!['Settings'];
    final settings = <String, String>{};

    for (var row in sheet.rows.skip(1)) {
      if (row.isEmpty || row[0]?.value == null) continue;
      settings[row[0]?.value?.toString() ?? ''] =
          row[1]?.value?.toString() ?? '';
    }

    return settings;
  }

  static Future<void> writeSettings(Map<String, String> settings) async {
    await initExcelFile();
    if (!_excel!.sheets.keys.contains('Settings')) {
      _addSettingsHeaders();
    }
    final sheet = _excel!['Settings'];

    // Clear existing data (keep header)
    while (sheet.maxRows > 1) {
      sheet.removeRow(1);
    }

    for (var entry in settings.entries) {
      sheet.appendRow([entry.key, entry.value]);
    }

    await saveExcelFile();
  }

  // Users
  static Future<List<User>> readUsers() async {
    await initExcelFile();
    if (!_excel!.sheets.keys.contains('Users')) {
      return [];
    }
    final sheet = _excel!['Users'];
    final users = <User>[];

    for (var row in sheet.rows.skip(1)) {
      if (row.isEmpty || row[0]?.value == null) continue;

      try {
        users.add(User(
          id: (row[0]?.value as num?)?.toInt() ?? 0,
          username: row[1]?.value?.toString() ?? '',
          email: row[2]?.value?.toString() ?? '',
          passwordHash: row[3]?.value?.toString() ?? '',
          role: row[4]?.value?.toString() ?? 'user',
          createdAt: row[5]?.value != null
              ? DateTime.parse(row[5]?.value?.toString() ?? '')
              : DateTime.now(),
        ));
      } catch (e) {
        continue;
      }
    }

    return users;
  }

  static Future<void> createUser(User user) async {
    await initExcelFile();

    // Check if user already exists
    final existingUsers = await readUsers();
    if (existingUsers
        .any((u) => u.id == user.id || u.username == user.username)) {
      return; // User already exists, don't create duplicate
    }

    if (!_excel!.sheets.keys.contains('Users')) {
      _addUserHeaders();
    }
    final sheet = _excel!['Users'];

    sheet.appendRow([
      user.id,
      user.username,
      user.email,
      user.passwordHash,
      user.role,
      user.createdAt.toIso8601String(),
    ]);

    await saveExcelFile();
  }

  static Future<User?> validateUser(String username, String password) async {
    try {
      final users = await readUsers();
      final passwordHash = _hashPassword(password);

      return users.firstWhere(
        (user) =>
            (user.username == username || user.email == username) &&
            user.passwordHash == passwordHash,
      );
    } catch (e) {
      return null;
    }
  }

  static String _hashPassword(String password) {
    // Simple hash for demo - in production use bcrypt or similar
    final bytes = utf8.encode(password);
    final digest = sha256.convert(bytes);
    return digest.toString();
  }

  // Initialize default data
  static Future<void> initializeDefaultData() async {
    await initExcelFile();

    // Always ensure admin user exists
    final users = await readUsers();
    final adminExists = users.any((user) => user.username == 'admin');
    if (!adminExists) {
      final adminUser = User(
        id: 1,
        username: 'admin',
        email: 'admin@pos.com',
        passwordHash: _hashPassword('admin123'),
        role: 'admin',
      );
      await createUser(adminUser);
    }

    // Create default menu items only if they don't exist
    final menuItems = await readMenuItems();
    if (menuItems.isEmpty) {
      final defaultMenuItems = [
        MenuItem(
          id: 1,
          name: 'Original Burger',
          category: 'Burgers',
          price: 5.99,
          image: 'items/1.png',
          description: 'Classic beef burger',
          inStock: true,
          stockCount: 11,
        ),
        MenuItem(
          id: 2,
          name: 'Double Burger',
          category: 'Burgers',
          price: 10.99,
          image: 'items/2.png',
          description: 'Double patty burger',
          inStock: true,
          stockCount: 10,
        ),
        MenuItem(
          id: 3,
          name: 'Cheese Burger',
          category: 'Burgers',
          price: 6.99,
          image: 'items/3.png',
          description: 'Burger with cheese',
          inStock: true,
          stockCount: 7,
        ),
        MenuItem(
          id: 4,
          name: 'Double Cheese Burger',
          category: 'Burgers',
          price: 12.99,
          image: 'items/4.png',
          description: 'Double patty with cheese',
          inStock: true,
          stockCount: 20,
        ),
      ];

      await writeMenuItems(defaultMenuItems);
    }

    // Create default settings only if they don't exist
    final settings = await readSettings();
    if (settings.isEmpty) {
      final defaultSettings = {
        'taxRate': '0.10',
        'currency': 'USD',
        'restaurantName': 'Lorem Restaurant',
        'tableNumber': '8',
      };
      await writeSettings(defaultSettings);
    }
  }
}
