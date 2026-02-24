import 'package:flutter/material.dart';

void main() {
  runApp(
    const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: LoginForm(),
    ),
  );
}

////////////////////////////////////////////////////////
/// GİRİŞ SAYFASI
////////////////////////////////////////////////////////

class LoginForm extends StatefulWidget {
  const LoginForm({super.key});

  @override
  State<LoginForm> createState() => _LoginFormState();
}

class _LoginFormState extends State<LoginForm> {
  final _formKey = GlobalKey<FormState>();
  String? _email;
  String? _password;

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Giriş Başarılı: $_email"),
          backgroundColor: Colors.green,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Kullanıcı Girişi")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Form(
          key: _formKey,
          autovalidateMode: AutovalidateMode.onUserInteraction,
          child: Column(
            children: [
              const Icon(Icons.lock_outline, size: 80, color: Colors.blue),
              const SizedBox(height: 20),

              /// EMAIL
              TextFormField(
                decoration: const InputDecoration(
                  labelText: "E-Posta",
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.email),
                ),
                keyboardType: TextInputType.emailAddress,
                validator: (value) =>
                    (value == null || !value.contains('@'))
                        ? "Geçerli bir e-posta girin"
                        : null,
                onSaved: (value) => _email = value,
              ),

              const SizedBox(height: 20),

              /// PASSWORD
              TextFormField(
                decoration: const InputDecoration(
                  labelText: "Şifre",
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.vpn_key),
                ),
                obscureText: true,
                validator: (value) =>
                    (value == null || value.length < 6)
                        ? "Şifre en az 6 karakter olmalı"
                        : null,
                onSaved: (value) => _password = value,
              ),

              const SizedBox(height: 30),

              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: _submitForm,
                  child: const Text("Giriş Yap"),
                ),
              ),

              const SizedBox(height: 10),

              TextButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const RegisterForm(),
                    ),
                  );
                },
                child: const Text("Hesabınız yok mu? Kayıt Olun"),
              )
            ],
          ),
        ),
      ),
    );
  }
}

////////////////////////////////////////////////////////
/// KAYIT OL SAYFASI
////////////////////////////////////////////////////////

class RegisterForm extends StatefulWidget {
  const RegisterForm({super.key});

  @override
  State<RegisterForm> createState() => _RegisterFormState();
}

class _RegisterFormState extends State<RegisterForm> {
  final _regKey = GlobalKey<FormState>();
  String? _name;
  String? _email;
  String? _password;

  void _register() {
    if (_regKey.currentState!.validate()) {
      _regKey.currentState!.save();

      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text("Kayıt Başarılı"),
          content: Text(
            "Hoş geldin $_name!\n$_email adresiyle kaydoldun.",
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Tamam"),
            )
          ],
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Yeni Hesap Oluştur"),
        backgroundColor: Colors.green,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Form(
          key: _regKey,
          child: Column(
            children: [
              /// NAME
              TextFormField(
                decoration: const InputDecoration(
                  labelText: "Ad Soyad",
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.person),
                ),
                validator: (value) =>
                    (value == null || value.isEmpty)
                        ? "Ad soyad gerekli"
                        : null,
                onSaved: (value) => _name = value,
              ),

              const SizedBox(height: 20),

              /// EMAIL
              TextFormField(
                decoration: const InputDecoration(
                  labelText: "E-Posta",
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.email),
                ),
                validator: (value) =>
                    (value == null || !value.contains('@'))
                        ? "Geçersiz e-posta"
                        : null,
                onSaved: (value) => _email = value,
              ),

              const SizedBox(height: 20),

              /// PASSWORD
              TextFormField(
                decoration: const InputDecoration(
                  labelText: "Şifre (Tekrar)",
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.security),
                ),
                obscureText: true,
                validator: (value) =>
                    (value == null || value.length < 6)
                        ? "Şifre zayıf"
                        : null,
                onSaved: (value) => _password = value,
              ),

              const SizedBox(height: 30),

              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                  ),
                  onPressed: _register,
                  child: const Text(
                    "Kayıt İşlemini Tamamla",
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ),

              const SizedBox(height: 10),

              IconButton(
                icon: const Icon(Icons.arrow_back),
                onPressed: () => Navigator.pop(context),
              )
            ],
          ),
        ),
      ),
    );
  }
}