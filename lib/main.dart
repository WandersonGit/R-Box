import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() => runApp(const RBox());
class RBox extends StatelessWidget {
  const RBox({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    title: 'R-Box',
    theme: ThemeData(useMaterial3: true, brightness: Brightness.dark,
      scaffoldBackgroundColor: const Color(0xFF090B10),
      colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF00D4C7), brightness: Brightness.dark, surface: const Color(0xFF181D27)),
      inputDecorationTheme: InputDecorationTheme(filled: true, fillColor: const Color(0xFF181D27), border: OutlineInputBorder(borderRadius: BorderRadius.circular(18), borderSide: BorderSide.none))),
    home: const LoginPage(),
  );
}
class LoginPage extends StatefulWidget {
  const LoginPage({super.key});
  @override
  State<LoginPage> createState() => _LoginPageState();
}
class _LoginPageState extends State<LoginPage> {
  final form = GlobalKey<FormState>();
  bool hidden = true;
  bool pressed = false;
  @override
  Widget build(BuildContext context) => Scaffold(
    body: SafeArea(child: Center(child: SingleChildScrollView(
      padding: const EdgeInsets.all(28),
      child: ConstrainedBox(constraints: const BoxConstraints(maxWidth: 420),
        child: Form(key: form, child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          const Icon(Icons.emoji_events_rounded, size: 68, color: Color(0xFF00D4C7)),
          const SizedBox(height: 16),
          const Text('R-Box', textAlign: TextAlign.center, style: TextStyle(fontSize: 40, fontWeight: FontWeight.w800, color: Color(0xFFF5F6FA))),
          const SizedBox(height: 8),
          const Text('Suas conquistas, em um só lugar.', textAlign: TextAlign.center, style: TextStyle(color: Color(0xFF94A3B8))),
          const SizedBox(height: 40),
          TextFormField(decoration: const InputDecoration(labelText: 'Usuário RetroAchievements', prefixIcon: Icon(Icons.person_outline)), autocorrect: false, validator: (v) => (v ?? '').trim().isEmpty ? 'Informe seu usuário' : null),
          const SizedBox(height: 14),
          TextFormField(obscureText: hidden, autocorrect: false, enableSuggestions: false, decoration: InputDecoration(labelText: 'Chave API', prefixIcon: const Icon(Icons.key_rounded), suffixIcon: IconButton(onPressed: () => setState(() => hidden = !hidden), icon: Icon(hidden ? Icons.visibility_off_outlined : Icons.visibility_outlined))), validator: (v) => (v ?? '').trim().isEmpty ? 'Informe sua chave API' : null),
          const SizedBox(height: 24),
          AnimatedScale(scale: pressed ? .95 : 1, duration: const Duration(milliseconds: 120),
            child: DecoratedBox(decoration: BoxDecoration(borderRadius: BorderRadius.circular(18), gradient: const LinearGradient(colors: [Color(0xFF007D79), Color(0xFF1754C9)])),
              child: Material(color: Colors.transparent, child: InkWell(borderRadius: BorderRadius.circular(18), onHighlightChanged: (v) => setState(() => pressed = v), onTap: () { HapticFeedback.lightImpact(); if (form.currentState!.validate()) { ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Prévia visual: integração com a API ainda não disponível.'))); } }, child: const Padding(padding: EdgeInsets.all(18), child: Text('Entrar', textAlign: TextAlign.center, style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white, fontSize: 16))))))),
          const SizedBox(height: 20),
          const Text('Prévia • 0.1.0', textAlign: TextAlign.center, style: TextStyle(color: Color(0xFF94A3B8), fontSize: 12)),
        ])),
      ),
    ))),
  );
}
