import 'package:flutter/material.dart';

void main() => runApp(SendMoneyApp());

class SendMoneyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'MoneyApp',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.blue),
      home: LoginPage(),
    );
  }
}

// ==================== LOGIN PAGE ====================
class LoginPage extends StatefulWidget {
  @override
  _LoginPageState createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  String username = '';
  String password = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Login")),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              TextFormField(
                decoration: InputDecoration(
                  labelText: 'Username',
                  border: OutlineInputBorder(),
                ),
                validator: (value) =>
                    value!.isEmpty ? 'Username cannot be empty' : null,
                onSaved: (value) => username = value!,
              ),
              SizedBox(height: 16),
              TextFormField(
                decoration: InputDecoration(
                  labelText: 'Password',
                  border: OutlineInputBorder(),
                ),
                obscureText: true,
                validator: (value) =>
                    value!.isEmpty ? 'Password cannot be empty' : null,
                onSaved: (value) => password = value!,
              ),
              SizedBox(height: 16),
              ElevatedButton(
                child: Text("Login"),
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    _formKey.currentState!.save();
                    Navigator.push(
                      context,
                      PageRouteBuilder(
                        pageBuilder: (context, animation, secondaryAnimation) =>
                            SendMoneyPage(),
                        transitionsBuilder:
                            (context, animation, secondaryAnimation, child) {
                          var begin = Offset(1.0, 0.0);
                          var end = Offset.zero;
                          var tween = Tween(begin: begin, end: end)
                              .chain(CurveTween(curve: Curves.ease));
                          return SlideTransition(
                              position: animation.drive(tween), child: child);
                        },
                      ),
                    );
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ==================== SEND MONEY PAGE ====================
class SendMoneyPage extends StatefulWidget {
  @override
  _SendMoneyPageState createState() => _SendMoneyPageState();
}

class _SendMoneyPageState extends State<SendMoneyPage> {
  final _formKey = GlobalKey<FormState>();
  String recipient = '';
  double amount = 0.0;
  String paymentMethod = 'Bank';
  bool isFavorite = false;
  bool showSuccess = false;

  List<String> paymentMethods = ['Bank', 'Wallet', 'Card'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Send Money")),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(16),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Welcome Message Container
                Container(
                  width: double.infinity,
                  padding: EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.blue[100],
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Center(
                    child: Text(
                      "Welcome, ready to send money?",
                      style:
                          TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
                SizedBox(height: 20),

                // Recipient Name
                TextFormField(
                  decoration: InputDecoration(
                    labelText: 'Recipient Name',
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) =>
                      value!.isEmpty ? 'Recipient name cannot be empty' : null,
                  onSaved: (value) => recipient = value!,
                ),
                SizedBox(height: 16),

                // Amount
                TextFormField(
                  decoration: InputDecoration(
                    labelText: 'Amount',
                    border: OutlineInputBorder(),
                  ),
                  keyboardType: TextInputType.number,
                  validator: (value) {
                    if (value == null || value.isEmpty) return 'Enter amount';
                    if (double.tryParse(value) == null ||
                        double.parse(value) <= 0)
                      return 'Enter positive number';
                    return null;
                  },
                  onSaved: (value) => amount = double.parse(value!),
                ),
                SizedBox(height: 16),

                // Payment Method Dropdown
                DropdownButtonFormField<String>(
                  value: paymentMethod,
                  items: paymentMethods
                      .map((method) =>
                          DropdownMenuItem(value: method, child: Text(method)))
                      .toList(),
                  onChanged: (value) => setState(() => paymentMethod = value!),
                  decoration: InputDecoration(
                    border: OutlineInputBorder(),
                    labelText: 'Payment Method',
                  ),
                ),
                SizedBox(height: 16),

                // Favorite Switch
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text("Mark as Favorite"),
                    Switch(
                      value: isFavorite,
                      onChanged: (value) => setState(() => isFavorite = value),
                    )
                  ],
                ),
                SizedBox(height: 16),

                // Send Money Button
                CustomSendButton(
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      _formKey.currentState!.save();
                      setState(() => showSuccess = true);
                      print(
                          'Sent \$${amount.toStringAsFixed(2)} to $recipient via $paymentMethod');
                    }
                  },
                ),
                SizedBox(height: 16),

                // Animated Success Message
                AnimatedOpacity(
                  duration: Duration(seconds: 1),
                  opacity: showSuccess ? 1 : 0,
                  child: Container(
                    padding: EdgeInsets.all(16),
                    color: Colors.green[300],
                    child: Text(
                      "Transaction Successful!",
                      style: TextStyle(color: Colors.white, fontSize: 16),
                    ),
                  ),
                ),

                SizedBox(height: 20),
                // Internet Image
                Center(
                  child: Image.network(
                    "https://images.unsplash.com/photo-1607746882042-944635dfe10e",
                    height: 150,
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

// ==================== CUSTOM BUTTON WIDGET ====================
class CustomSendButton extends StatelessWidget {
  final VoidCallback onPressed;

  CustomSendButton({required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.blue,
        padding: EdgeInsets.symmetric(vertical: 16, horizontal: 32),
        textStyle: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
      ),
      child: Center(child: Text("Send Money")),
    );
  }
}
