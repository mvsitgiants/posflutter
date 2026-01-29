import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/user.dart';
import '../services/excel_service.dart';

class AuthState {
  final User? user;
  final bool isAuthenticated;

  AuthState({
    this.user,
    this.isAuthenticated = false,
  });

  AuthState copyWith({
    User? user,
    bool? isAuthenticated,
  }) {
    return AuthState(
      user: user ?? this.user,
      isAuthenticated: isAuthenticated ?? this.isAuthenticated,
    );
  }
}

class AuthNotifier extends StateNotifier<AuthState> {
  AuthNotifier() : super(AuthState()) {
    _loadSavedUser();
  }

  Future<void> _loadSavedUser() async {
    // Ensure Excel file is initialized before reading users
    await ExcelService.initExcelFile();
    await ExcelService.initializeDefaultData();

    final prefs = await SharedPreferences.getInstance();
    final userId = prefs.getInt('userId');
    if (userId != null) {
      try {
        final users = await ExcelService.readUsers();
        final user = users.firstWhere((u) => u.id == userId);
        if (user.id == userId) {
          state = AuthState(user: user, isAuthenticated: true);
        }
      } catch (e) {
        // User not found, clear saved data
        await prefs.remove('userId');
      }
    }
  }

  Future<bool> login(String username, String password,
      {bool rememberMe = false}) async {
    try {
      // Ensure Excel is initialized before validation
      await ExcelService.initExcelFile();
      await ExcelService.initializeDefaultData();

      final user = await ExcelService.validateUser(username, password);
      if (user != null) {
        state = AuthState(user: user, isAuthenticated: true);

        if (rememberMe) {
          final prefs = await SharedPreferences.getInstance();
          await prefs.setInt('userId', user.id);
        }

        return true;
      }
      return false;
    } catch (e) {
      print('Login error: $e');
      return false;
    }
  }

  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('userId');
    state = AuthState();
  }
}

final authProvider = StateNotifierProvider<AuthNotifier, AuthState>((ref) {
  return AuthNotifier();
});

final isAuthenticatedProvider = Provider<bool>((ref) {
  return ref.watch(authProvider).isAuthenticated;
});

final currentUserProvider = Provider<User?>((ref) {
  return ref.watch(authProvider).user;
});
