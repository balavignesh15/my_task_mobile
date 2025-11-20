import 'package:flutter/material.dart';
import '../dashboard/dashboard_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _mobileController = TextEditingController();
  final TextEditingController _otpController = TextEditingController();
  
  String? _mobileNumber;
  bool _isMobileNumberValid = false; 
  bool _isOtpSent = false;
  bool _isOtpComplete = false; 

  // ... (initState, dispose, _updateMobileValidation, _updateOtpCompletion, _sendOtp, _login methods remain exactly the same)
  @override
  void initState() {
    super.initState();
    _mobileController.addListener(_updateMobileValidation);
    _otpController.addListener(_updateOtpCompletion);
  }

  @override
  void dispose() {
    _mobileController.removeListener(_updateMobileValidation);
    _otpController.removeListener(_updateOtpCompletion);
    _mobileController.dispose();
    _otpController.dispose();
    super.dispose();
  }

  void _updateMobileValidation() {
    final isValid = _mobileController.text.length == 10;
    if (_isMobileNumberValid != isValid) {
      setState(() {
        _isMobileNumberValid = isValid;
      });
    }
  }

  void _updateOtpCompletion() {
    final isComplete = _otpController.text.length == 4;
    if (_isOtpComplete != isComplete) {
      setState(() {
        _isOtpComplete = isComplete;
      });
    }
  }

  void _sendOtp() {
    if (_formKey.currentState!.validate()) {
      setState(() {
        _mobileNumber = _mobileController.text;
        _isOtpSent = true;
      });
      ScaffoldMessenger.of(context).showSnackBar(
         SnackBar(content: Text('Mock OTP sent to $_mobileNumber. Use 1234.')),
      );
    }
  }

  void _login() {
    if (_isOtpComplete) {
      if (_otpController.text == '1234') {
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(builder: (_) => const DashboardScreen()),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Error: Invalid Mock OTP. Try 1234.'), backgroundColor: Colors.red),
        );
      }
    }
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
   
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(32.0),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
            
                Icon(
                  Icons.phone_android, 
                  size: 80, 
                  color: Theme.of(context).colorScheme.primary,
                ),
                const SizedBox(height: 16),
                Text(
                  'Welcome Back',
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.headlineLarge,
                ),
                const SizedBox(height: 8),
                Text(
                  'Sign in securely with your mobile number.',
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: Colors.grey.shade600),
                ),
                const SizedBox(height: 48), 

               
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: TextFormField(
                        
                        controller: _mobileController,
                        keyboardType: TextInputType.phone,
                        maxLength: 10,
                        enabled: !_isOtpSent, 
                        decoration: const InputDecoration(
                          
                          labelText: 'Mobile Number',
                          border: OutlineInputBorder(),
                          counterText: '', 
                          prefixIcon: Icon(Icons.phone),
                        ),
                        validator: (value) {
                          if (value == null || value.length != 10) {
                            return '10 digits required';
                          }
                          return null;
                        },
                      ),
                    ),
                    const SizedBox(width: 12),
                  ElevatedButton(
  onPressed: (_isMobileNumberValid && !_isOtpSent) ? _sendOtp : null,
  style: ElevatedButton.styleFrom(
    backgroundColor: Colors.purple,           // button color
    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
    minimumSize: const Size(100, 50),
    elevation: 2,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(10), // 10px radius
    ),
  ),
  child: Text(
    _isOtpSent ? 'Sent' : 'Send OTP',
    style: const TextStyle(color: Colors.white),
  ),
),

                  ],
                ),
                
                const SizedBox(height: 32),

                TextFormField(
                  controller: _otpController,
                  keyboardType: TextInputType.number,
                  maxLength: 4,
                  enabled: _isOtpSent, 
                  decoration: const InputDecoration(
                    labelText: 'OTP (Mock: 1234)',
                    border: OutlineInputBorder(),
                    counterText: '', 
                    prefixIcon: Icon(Icons.lock_open),
                  ),
                  validator: (value) {
                    if (_isOtpSent && (value == null || value.length != 4)) {
                      return 'Enter 4-digit OTP';
                    }
                    return null;
                  },
                ),

                if (_isOtpSent)
                  const Padding(
                    padding: EdgeInsets.only(top: 8.0),
                    child: Text(
                      'OTP field is now active.',
                      style: TextStyle(color: Colors.green, fontWeight: FontWeight.w500),
                    ),
                  ),

                const SizedBox(height: 48),

               ElevatedButton(
  onPressed: (_isOtpSent && _isOtpComplete) ? _login : null,
  style: ElevatedButton.styleFrom(
    backgroundColor: Colors.purple,               // button color
    minimumSize: const Size(double.infinity, 56),
    textStyle: const TextStyle(fontSize: 18),
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(10),    // radius 10
    ),
  ),
  child: const Text(
    'Login',
    style: TextStyle(color: Colors.white),
  ),
),

              ],
            ),
          ),
        ),
      ),
    );
  }
}