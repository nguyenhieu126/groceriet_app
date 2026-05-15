import 'package:flutter/material.dart';
import 'package:groceriet_app/src/module/login/login_page.dart';

class SignupPage extends StatefulWidget {
  @override
  _SignupPageState createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  bool _isShowPass = false;
  TextEditingController _usernameController = TextEditingController();
  TextEditingController _emailController = TextEditingController();
  TextEditingController _passwordController = TextEditingController();
  var _usernameError = "Vui lòng nhập tên đăng nhập";
  var _emailError = "Vui lòng nhập đúng định dạng email";
  var _passwordError =
      "Vui lòng nhập mật khẩu có ít nhất 6 ký tự, chứa ít nhất 1 chữ hoa, 1 chữ thường và 1 số";
  var _isValidUsername = false;
  var _isValidEmail = false;
  var _isValidPassword = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        padding: EdgeInsets.fromLTRB(30, 0, 30, 0),
        constraints: BoxConstraints.expand(),
        color: Colors.white,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Center(
              child: Container(
                width: 70,
                height: 70,
                padding: EdgeInsets.all(15),
                decoration: BoxDecoration(
                  color: const Color.fromARGB(255, 225, 231, 225),
                  shape: BoxShape.circle,
                ),
                child: FlutterLogo(),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(10, 80, 0, 20),
              child: Text(
                "Sign up",
                style: TextStyle(
                  fontSize: 38,
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(0, 0, 0, 10),
              child: Text(
                "Enter your credentials to continue",
                style: TextStyle(
                  fontSize: 18,
                  color: const Color.fromARGB(255, 167, 164, 164),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(0, 0, 0, 20),
              child: TextField(
                controller: _usernameController,
                style: TextStyle(fontSize: 18, color: Colors.black),
                decoration: InputDecoration(
                  labelText: "Username",
                  errorText: _isValidUsername ? _usernameError : null,
                  labelStyle: TextStyle(
                    fontSize: 18,
                    color: const Color.fromARGB(255, 167, 164, 164),
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(0, 0, 0, 20),
              child: TextField(
                controller: _emailController,
                style: TextStyle(fontSize: 18, color: Colors.black),
                decoration: InputDecoration(
                  labelText: "Email",
                  errorText: _isValidEmail ? _emailError : null,
                  labelStyle: TextStyle(
                    fontSize: 18,
                    color: const Color.fromARGB(255, 167, 164, 164),
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(0, 0, 0, 20),
              child: TextField(
                controller: _passwordController,
                style: TextStyle(fontSize: 18, color: Colors.black),
                obscureText: !_isShowPass,
                decoration: InputDecoration(
                  labelText: "Password",
                  errorText: _isValidPassword ? _passwordError : null,
                  labelStyle: TextStyle(
                    fontSize: 18,
                    color: const Color.fromARGB(255, 167, 164, 164),
                  ),
                  suffixIcon: IconButton(
                    icon: Icon(
                      _isShowPass ? Icons.visibility : Icons.visibility_off,
                    ),
                    onPressed: () {
                      onTaggleShowPass();
                    },
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(0, 0, 0, 20),
              child: Text.rich(
                TextSpan(
                  text: "By continuing you agree to our ",
                  style: TextStyle(fontSize: 14, color: Colors.grey),
                  children: [
                    TextSpan(
                      text: "Terms of Service",
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.green,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    TextSpan(
                      text: " and ",
                      style: TextStyle(fontSize: 14, color: Colors.grey),
                    ),
                    TextSpan(
                      text: "Privacy Policy",
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.green,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(0, 20, 0, 0),
              child: SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    shape: const RoundedRectangleBorder(
                      borderRadius: BorderRadius.all(Radius.circular(15)),
                    ),
                  ),
                  onPressed: () {
                    onSignupClicked();
                  },
                  child: Text(
                    "Sign up",
                    style: TextStyle(fontSize: 18, color: Colors.white),
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(0, 20, 0, 0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: <Widget>[
                  Text(
                    "Already have an account? ",
                    style: TextStyle(
                      fontSize: 16,
                      color: const Color.fromARGB(255, 55, 54, 54),
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      onSigninClicked();
                    },
                    child: Text(
                      "Sign in",
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.green,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  void onTaggleShowPass() {
    setState(() {
      _isShowPass = !_isShowPass;
    });
  }

  void onSigninClicked() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => LoginPage()),
    );
  }

  void onSignupClicked() {
    String email = _emailController.text.trim();

    setState(() {
      if (_usernameController.text.isEmpty) {
        _isValidUsername = true;
      } else {
        _isValidUsername = false;
      }

      if (!email.endsWith("@gmail.com") || email.length < 12) {
        _isValidEmail = true;
      } else {
        _isValidEmail = false;
      }

      if (_passwordController.text.length < 6 ||
          !_passwordController.text.contains(RegExp(r'[A-Z]')) ||
          !_passwordController.text.contains(RegExp(r'[a-z]')) ||
          !_passwordController.text.contains(RegExp(r'[0-9]'))) {
        _isValidPassword = true;
      } else {
        _isValidPassword = false;
      }

      if (!_isValidEmail && !_isValidPassword) {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => LoginPage()),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Vui lòng kiểm tra lại thông tin đăng ký")),
        );
      }
    });
  }
}
