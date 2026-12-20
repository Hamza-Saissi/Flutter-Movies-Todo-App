import 'package:material_ui/material_ui.dart';
import '../models/user.dart';

class LoginPage extends StatefulWidget {
  final Function(User) onLogin;
  const LoginPage({super.key, required this.onLogin});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _email = TextEditingController();
  final _password = TextEditingController();
  bool _hidePassword = true;

  void _login() {
    if (_formKey.currentState!.validate()) {
      widget.onLogin(User(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        name: _name.text.trim(),
        email: _email.text.trim(),
        password: _password.text,
        createdAt: DateTime.now(),
      ));
    }
  }

  @override
  void dispose() {
    _name.dispose();
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 420),
            child: Card(
              child: Padding(
                padding: const EdgeInsets.all(28),
                child: Form(
                  key: _formKey,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const CircleAvatar(
                        radius: 32,
                        backgroundColor: Color(0xFF5E35B1),
                        child: Icon(Icons.movie_filter, color: Colors.white, size: 32),
                      ),
                      const SizedBox(height: 16),
                      const Text('Movie Planner', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                      const Text('Bienvenue ! Connectez-vous.', style: TextStyle(color: Colors.grey)),
                      const SizedBox(height: 24),
                      TextFormField(
                        controller: _name,
                        decoration: const InputDecoration(labelText: 'Nom', hintText: 'Ex: Hamza', prefixIcon: Icon(Icons.person)),
                        validator: (v) => (v == null || v.trim().length < 2) ? 'Minimum 2 caractères' : null,
                      ),
                      const SizedBox(height: 14),
                      TextFormField(
                        controller: _email,
                        keyboardType: TextInputType.emailAddress,
                        decoration: const InputDecoration(labelText: 'Email', hintText: 'hamza@email.com', prefixIcon: Icon(Icons.email)),
                        validator: (v) => (v == null || !v.contains('@') || !v.contains('.')) ? 'Email invalide' : null,
                      ),
                      const SizedBox(height: 14),
                      TextFormField(
                        controller: _password,
                        obscureText: _hidePassword,
                        onFieldSubmitted: (_) => _login(),
                        decoration: InputDecoration(
                          labelText: 'Mot de passe',
                          prefixIcon: const Icon(Icons.lock),
                          suffixIcon: IconButton(
                            icon: Icon(_hidePassword ? Icons.visibility_off : Icons.visibility),
                            onPressed: () => setState(() => _hidePassword = !_hidePassword),
                          ),
                        ),
                        validator: (v) => (v == null || v.length < 6) ? 'Minimum 6 caractères' : null,
                      ),
                      const SizedBox(height: 24),
                      SizedBox(
                        width: double.infinity,
                        height: 48,
                        child: FilledButton(onPressed: _login, child: const Text('Se connecter')),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}