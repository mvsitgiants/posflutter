import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/auth_provider.dart';
import '../utils/responsive.dart';
import '../services/excel_service.dart';

class LoginPage extends ConsumerStatefulWidget {
  const LoginPage({Key? key}) : super(key: key);

  @override
  ConsumerState<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends ConsumerState<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  final _usernameController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _rememberMe = false;
  bool _isLoading = false;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    _initializeApp();
  }

  Future<void> _initializeApp() async {
    await ExcelService.initExcelFile();
    await ExcelService.initializeDefaultData();
  }

  @override
  void dispose() {
    _usernameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _handleLogin() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    final success = await ref.read(authProvider.notifier).login(
          _usernameController.text.trim(),
          _passwordController.text,
          rememberMe: _rememberMe,
        );

    setState(() {
      _isLoading = false;
    });

    if (!success) {
      setState(() {
        _errorMessage = 'Invalid username or password';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final isMobile = Responsive.isMobile(context);

    return Scaffold(
      backgroundColor: Colors.grey[100],
      body: Center(
        child: SingleChildScrollView(
          padding: Responsive.scaledPaddingAll(20),
          child: ConstrainedBox(
            constraints: BoxConstraints(
              maxWidth: isMobile ? double.infinity : 400,
            ),
            child: Form(
              key: _formKey,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Logo
                  Icon(
                    Icons.fastfood,
                    size: Responsive.scaleWidth(80),
                    color: Colors.deepOrange,
                  ),
                  SizedBox(height: Responsive.scaleHeight(20)),

                  // Title
                  Text(
                    'POS Food',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: Responsive.getFontSize(context, 32),
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  SizedBox(height: Responsive.scaleHeight(8)),
                  Text(
                    'Sign in to continue',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: Responsive.getFontSize(context, 14),
                      color: Colors.grey[600],
                    ),
                  ),
                  SizedBox(height: Responsive.scaleHeight(40)),

                  // Error message
                  if (_errorMessage != null)
                    Container(
                      padding: Responsive.scaledPaddingAll(12),
                      margin:
                          EdgeInsets.only(bottom: Responsive.scaleHeight(16)),
                      decoration: BoxDecoration(
                        color: Colors.red[50],
                        borderRadius:
                            BorderRadius.circular(Responsive.scaleRadius(8)),
                        border: Border.all(color: Colors.red[300]!),
                      ),
                      child: Row(
                        children: [
                          Icon(Icons.error_outline,
                              color: Colors.red,
                              size: Responsive.scaleWidth(20)),
                          SizedBox(width: Responsive.scaleWidth(8)),
                          Expanded(
                            child: Text(
                              _errorMessage!,
                              style: TextStyle(
                                color: Colors.red[700],
                                fontSize: Responsive.getFontSize(context, 12),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                  // Username field
                  TextFormField(
                    controller: _usernameController,
                    decoration: InputDecoration(
                      labelText: 'Username or Email',
                      prefixIcon: Icon(Icons.person),
                      border: OutlineInputBorder(
                        borderRadius:
                            BorderRadius.circular(Responsive.scaleRadius(12)),
                      ),
                      filled: true,
                      fillColor: Colors.white,
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter username or email';
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: Responsive.scaleHeight(16)),

                  // Password field
                  TextFormField(
                    controller: _passwordController,
                    obscureText: true,
                    decoration: InputDecoration(
                      labelText: 'Password',
                      prefixIcon: Icon(Icons.lock),
                      border: OutlineInputBorder(
                        borderRadius:
                            BorderRadius.circular(Responsive.scaleRadius(12)),
                      ),
                      filled: true,
                      fillColor: Colors.white,
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter password';
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: Responsive.scaleHeight(12)),

                  // Remember me
                  Row(
                    children: [
                      Checkbox(
                        value: _rememberMe,
                        onChanged: (value) {
                          setState(() {
                            _rememberMe = value ?? false;
                          });
                        },
                        activeColor: Colors.deepOrange,
                      ),
                      Text(
                        'Remember me',
                        style: TextStyle(
                          fontSize: Responsive.getFontSize(context, 12),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: Responsive.scaleHeight(24)),

                  // Login button
                  ElevatedButton(
                    onPressed: _isLoading ? null : _handleLogin,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.deepOrange,
                      foregroundColor: Colors.white,
                      padding: Responsive.scaledSymmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius:
                            BorderRadius.circular(Responsive.scaleRadius(12)),
                      ),
                    ),
                    child: _isLoading
                        ? SizedBox(
                            height: Responsive.scaleHeight(20),
                            width: Responsive.scaleWidth(20),
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              valueColor:
                                  AlwaysStoppedAnimation<Color>(Colors.white),
                            ),
                          )
                        : Text(
                            'Login',
                            style: TextStyle(
                              fontSize: Responsive.getFontSize(context, 16),
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                  ),
                  SizedBox(height: Responsive.scaleHeight(20)),

                  // Default credentials hint
                  Container(
                    padding: Responsive.scaledPaddingAll(12),
                    decoration: BoxDecoration(
                      color: Colors.blue[50],
                      borderRadius:
                          BorderRadius.circular(Responsive.scaleRadius(8)),
                      border: Border.all(color: Colors.blue[300]!),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Default Credentials:',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: Responsive.getFontSize(context, 12),
                            color: Colors.blue[900],
                          ),
                        ),
                        SizedBox(height: Responsive.scaleHeight(4)),
                        Text(
                          'Username: admin\nPassword: admin123',
                          style: TextStyle(
                            fontSize: Responsive.getFontSize(context, 11),
                            color: Colors.blue[700],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
