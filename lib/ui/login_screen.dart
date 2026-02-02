import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../logic/state_provider.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _pinController = TextEditingController();
  String _selectedRole = 'farmer'; // farmer, dealer, admin
  bool _isLoading = false;
  String? _errorMessage;

  final Map<String, dynamic> _roleConfig = {
    'farmer': {
      'label': 'Farmer (किसान)',
      'icon': Icons.agriculture,
      'color': Color(0xFF2E7D32),
      'desc': 'Scan crops & Sell produce'
    },
    'dealer': {
      'label': 'Dealer (व्यापारी)',
      'icon': Icons.store,
      'color': Color(0xFF1565C0),
      'desc': 'Manage Warehouse & Inventory'
    },
    'admin': {
      'label': 'Admin (प्रशासक)',
      'icon': Icons.admin_panel_settings,
      'color': Color(0xFF424242),
      'desc': 'Manage Users & Dashboard'
    }
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 40),
              // Government Header
              Center(
                child: Column(
                  children: [
                    Image.asset('assets/images/logo.png', height: 80, errorBuilder: (c,o,s) => const Icon(Icons.spa, size: 80, color: Color(0xFFFF9933))),
                    const SizedBox(height: 16),
                    Text('Ulpadh Parakh', 
                      style: GoogleFonts.poppins(fontSize: 28, fontWeight: FontWeight.bold, color: const Color(0xFF2E7D32))),
                    Text('फसल-परख', 
                      style: GoogleFonts.notoSans(fontSize: 24, fontWeight: FontWeight.bold, color: const Color(0xFF2E7D32))),
                    const SizedBox(height: 8),
                    Text('Harvest Decision Assistant', style: GoogleFonts.poppins(color: Colors.grey[600])),
                    const Padding(
                      padding: EdgeInsets.symmetric(vertical: 20),
                      child: Divider(color: Color(0xFFFF9933), thickness: 3, indent: 100, endIndent: 100),
                    ),
                  ],
                ),
              ),

              Text('Select Role / भूमिका चुनें', style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.w600)),
              const SizedBox(height: 16),
              
              // Role Selection
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _buildRoleCard('farmer'),
                  _buildRoleCard('dealer'),
                  _buildRoleCard('admin'),
                ],
              ),
              
              const SizedBox(height: 40),
              
              // Login Form
              Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: Colors.grey[50],
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: Colors.grey[200]!),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Login as ${_roleConfig[_selectedRole]['label']}',
                      style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.bold, color: _roleConfig[_selectedRole]['color']),
                    ),
                    const SizedBox(height: 24),
                    
                    if (_selectedRole == 'admin') ...[
                       TextField(
                        controller: _pinController,
                        keyboardType: TextInputType.number,
                        obscureText: true,
                        decoration: const InputDecoration(
                          labelText: 'Admin PIN / पिन',
                          border: OutlineInputBorder(),
                          prefixIcon: Icon(Icons.lock),
                        ),
                      ),
                    ] else ...[
                      TextField(
                        controller: _phoneController,
                        keyboardType: TextInputType.phone,
                        decoration: const InputDecoration(
                          labelText: 'Mobile Number / मोबाइल नंबर',
                          hintText: 'e.g. 9876543210',
                          border: OutlineInputBorder(),
                          prefixIcon: Icon(Icons.phone),
                        ),
                      ),
                    ],

                    if (_errorMessage != null) ...[
                      const SizedBox(height: 12),
                      Text(_errorMessage!, style: const TextStyle(color: Colors.red)),
                    ],

                    const SizedBox(height: 24),
                    SizedBox(
                      width: double.infinity,
                      height: 56,
                      child: ElevatedButton(
                        onPressed: _isLoading ? null : _handleLogin,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: _roleConfig[_selectedRole]['color'],
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                        ),
                        child: _isLoading 
                          ? const CircularProgressIndicator(color: Colors.white)
                          : Text('LOGIN / प्रवेश करें', style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.w600)),
                      ),
                    ),
                  ],
                ),
              ),
              
              const SizedBox(height: 20),
              // Dummy Text for Demo
              if (_selectedRole != 'admin')
                Center(
                  child: TextButton(
                    onPressed: () {
                       // Quick Demo Setup
                       if (_selectedRole == 'farmer') {
                         _phoneController.text = "9876543210"; // Ramesh
                       } else {
                         _phoneController.text = "9876543211"; // Suresh (Dealer)
                       }
                    },
                    child: const Text('Fill Demo Credentials'),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildRoleCard(String role) {
    bool isSelected = _selectedRole == role;
    var config = _roleConfig[role];
    
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedRole = role;
          _errorMessage = null;
        });
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        width: 100,
        height: 120,
        decoration: BoxDecoration(
          color: isSelected ? config['color'].withOpacity(0.1) : Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isSelected ? config['color'] : Colors.grey[300]!,
            width: isSelected ? 2 : 1,
          ),
          boxShadow: isSelected ? [
            BoxShadow(color: config['color'].withOpacity(0.2), blurRadius: 8, offset: const Offset(0, 4))
          ] : [],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(config['icon'], size: 40, color: config['color']),
            const SizedBox(height: 12),
            Text(
              role.toUpperCase(),
              style: GoogleFonts.poppins(
                fontSize: 12, 
                fontWeight: FontWeight.bold,
                color: config['color']
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _handleLogin() async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      final appState = Provider.of<AppState>(context, listen: false);

      if (_selectedRole == 'admin') {
        if (_pinController.text == '1234') {
          // Admin Login Success
          // Assuming we navigate to special Admin Dashboard
          Navigator.pushReplacementNamed(context, '/admin'); 
        } else {
           setState(() => _errorMessage = 'Invalid PIN');
        }
      } else {
        // Farmer/Dealer Login
        final phone = _phoneController.text;
        final success = await appState.login(phone, _selectedRole);
        
        // Route based on role
        final targetRoute = _selectedRole == 'dealer' ? '/dealer' : '/';
        
        if (success) {
           Navigator.pushReplacementNamed(context, targetRoute);
        } else {
          // User not found - require admin to add them first
          setState(() => _errorMessage = 'User not registered. Please contact admin to register.');
        }
      }
    } catch (e) {
      setState(() => _errorMessage = "Login Failed: $e");
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }
}
