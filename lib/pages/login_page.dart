import 'dart:ui';
import 'package:adventurer_guild/widgets/input_field_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();

  // Controller untuk mengambil data
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _levelController = TextEditingController();
  final TextEditingController _rankController = TextEditingController();
  final TextEditingController _jobController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _passwordController.dispose();
    _levelController.dispose();
    _rankController.dispose();
    _jobController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Scaffold(
      backgroundColor: colorScheme.surface, // Deep purple
      body: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: const NetworkImage(
              'https://images.unsplash.com/photo-1614850523459-c2f4c699c52e?auto=format&fit=crop&q=80&w=1000', // Magical 3D gradient
            ),
            fit: BoxFit.cover,
            colorFilter: ColorFilter.mode(
              const Color(0xFF0D0221).withOpacity(0.6),
              BlendMode.darken,
            ),
          ),
        ),
        child: Center(
          child: SingleChildScrollView(
            child: Form(
              key: _formKey,
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(24),
                  child: BackdropFilter(
                    filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
                    child: Container(
                      padding: const EdgeInsets.all(32.0),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.05),
                        borderRadius: BorderRadius.circular(24),
                        border: Border.all(
                          color: Colors.white.withOpacity(0.2),
                          width: 1.5,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.2),
                            blurRadius: 30,
                            spreadRadius: 5,
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.auto_awesome,
                            size: 64,
                            color: colorScheme.primary,
                          ),
                          const SizedBox(height: 24),
                          Text(
                            "Guild Registration",
                            textAlign: TextAlign.center,
                            style: GoogleFonts.outfit(
                              textStyle: const TextStyle(
                                fontSize: 32,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                                letterSpacing: 1.5,
                              ),
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            "Identify yourself to enter the Adventurer's Guild.",
                            textAlign: TextAlign.center,
                            style: GoogleFonts.outfit(
                              textStyle: TextStyle(
                                color: Colors.white.withOpacity(0.7),
                                fontSize: 14,
                              ),
                            ),
                          ),
                      const SizedBox(height: 32),

                      // Input Name
                      Inputfieldwidget(
                        controller: _nameController,
                        label: "State Your Name",
                        hintText: "Enter your full name",
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return "Name cannot be empty.";
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 16),

                      // Input Password
                      Inputfieldwidget(
                        controller: _passwordController,
                        label: "Secret Password",
                        hintText: "Enter a secure password",
                        obscureText: true,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return "Password must consist of at least 8 characters.";
                          }
                          if (value.length < 8) {
                            return "Password must be at least 8 characters.";
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 16),

                      // Input Level
                      Inputfieldwidget(
                        controller: _levelController,
                        keyboardType: TextInputType.number,
                        inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                        label: "Level of Attainment",
                        hintText: "e.g. 15",
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return "only numbers can be filled in.";
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 16),

                      // Input Rank
                      Inputfieldwidget(
                        controller: _rankController,
                        maxLength: 1,
                        inputFormatters: [
                          FilteringTextInputFormatter.allow(
                            RegExp('[a-zA-Z]'),
                          ),
                        ],
                        label: "Guild Rank",
                        hintText: "A, B, C, D, E, F, S",
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return "Only letters may be filled in.";
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 16),

                      // Input Job
                      Inputfieldwidget(
                        controller: _jobController,
                        label: "Job Class",
                        hintText: "e.g. Swordsman, Mage, Archer",
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return "Job Class cannot be empty.";
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 40),

                      // Submit Button
                      Container(
                        height: 55,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(16),
                          gradient: LinearGradient(
                            colors: [
                              colorScheme.primary,
                              const Color(0xFF00C6FF),
                            ],
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: colorScheme.primary.withOpacity(0.4),
                              blurRadius: 12,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: ElevatedButton(
                          onPressed: () {
                            if (_formKey.currentState!.validate()) {
                              Navigator.pushReplacementNamed(
                                context,
                                "/",
                                arguments: {
                                  'name': _nameController.text,
                                  'level': int.tryParse(_levelController.text) ?? 1,
                                  'role': _jobController.text,
                                  'rank': _rankController.text.toUpperCase(),
                                },
                              );
                            }
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.transparent,
                            shadowColor: Colors.transparent,
                            foregroundColor: const Color(0xFF0D0221),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                            ),
                          ),
                          child: Text(
                            "ENTER GUILD",
                            style: GoogleFonts.outfit(
                              textStyle: const TextStyle(
                                letterSpacing: 2,
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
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
