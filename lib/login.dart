import 'package:flutter/material.dart';
import 'signup.dart';
import 'ListViewDemo.dart'; // Navigate to travel page after login
import 'CardListViewDemo.dart'; // Optional Card demo page

// ------------------------------------------------------------
// ORIGINAL COMMENT:
// In-memory storage for simplicity (email -> password)
// ------------------------------------------------------------
// UPDATED COMMENT FOR OPEN BOOK EXAM:
// This Map stores user credentials temporarily in memory.
// Key: email, Value: password
// Note: In a real app, credentials would be stored securely in a database.
// ------------------------------------------------------------
Map<String, String> users = {};

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  // ------------------------------------------------------------
  // ORIGINAL COMMENT: Controllers for email and password inputs
  // ------------------------------------------------------------
  // UPDATED COMMENT FOR OPEN BOOK EXAM:
  // TextEditingController allows reading and manipulating text input fields.
  // Used here for email and password.
  // ------------------------------------------------------------
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Login"), centerTitle: true),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // ------------------------------------------------------------
            // ORIGINAL COMMENT: Email input field
            // ------------------------------------------------------------
            // UPDATED COMMENT FOR OPEN BOOK EXAM:
            // User types email here. OutlineInputBorder adds a visible border.
            // TextEditingController.text retrieves the input value.
            // ------------------------------------------------------------
            TextField(
              controller: emailController,
              decoration: const InputDecoration(
                labelText: "Email",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),

            // ------------------------------------------------------------
            // ORIGINAL COMMENT: Password input field
            // ------------------------------------------------------------
            // UPDATED COMMENT FOR OPEN BOOK EXAM:
            // User types password here. obscureText: true hides the input for security.
            // ------------------------------------------------------------
            TextField(
              controller: passwordController,
              obscureText: true,
              decoration: const InputDecoration(
                labelText: "Password",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 30),

            // ------------------------------------------------------------
            // ORIGINAL COMMENT: Login button
            // ------------------------------------------------------------
            // UPDATED COMMENT FOR OPEN BOOK EXAM:
            // Validates inputs, checks if user exists, verifies password.
            // On success, navigates to ListViewDemo using Navigator.pushReplacement.
            // ------------------------------------------------------------
            ElevatedButton(
              onPressed: () {
                String email = emailController.text.trim();
                String password = passwordController.text.trim();

                // Validate empty fields
                if (email.isEmpty || password.isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                        content: Text("Please enter email and password")),
                  );
                  return;
                }

                // Check if user exists
                if (!users.containsKey(email)) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                        content: Text("Account not found. Please sign up.")),
                  );
                  return;
                }

                // Verify password
                if (users[email] != password) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Incorrect password")),
                  );
                  return;
                }

                // Navigate to ListViewDemo
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (_) => const ListViewDemo()),
                );
              },
              child: const Text("Login"),
            ),
            const SizedBox(height: 20),

            // ------------------------------------------------------------
            // ORIGINAL COMMENT: Navigate to Signup page
            // ------------------------------------------------------------
            // UPDATED COMMENT FOR OPEN BOOK EXAM:
            // TextButton navigates to Signup page using Navigator.pushReplacement.
            // ------------------------------------------------------------
            TextButton(
              onPressed: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (_) => const Signup()),
                );
              },
              child: const Text("Don't have an account? Sign Up"),
            ),
            const SizedBox(height: 20),

            // ------------------------------------------------------------
            // ORIGINAL COMMENT: Optional Card Demo navigation
            // ------------------------------------------------------------
            // UPDATED COMMENT FOR OPEN BOOK EXAM:
            // Navigates to CardListViewDemo for practicing exam exercises.
            // Uses Navigator.push (not replacement) to allow going back.
            // ------------------------------------------------------------
            TextButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const CardListViewDemo()),
                );
              },
              child: const Text("Open Card Demo (Exam Practice)"),
            ),
          ],
        ),
      ),
    );
  }
}

// ------------------------------------------------------------
// POTENTIAL EXAM QUESTIONS (and how to answer from code):
// ------------------------------------------------------------
// Q1: How do you validate empty inputs in Flutter?
//     -> Check email.isEmpty || password.isEmpty in onPressed.
//
// Q2: How do you verify if a user exists and password matches?
//     -> Use users.containsKey(email) and users[email] == password
//
// Q3: How is navigation performed after login?
//     -> Navigator.pushReplacement(context, MaterialPageRoute(...))
//
// Q4: How do you go from Login page to Signup page?
//     -> TextButton onPressed navigates using Navigator.pushReplacement
//
// Q5: How do you open the Card Demo page without replacing current page?
//     -> Use Navigator.push(context, MaterialPageRoute(...))
//
// Q6: How is password hidden in the TextField?
//     -> obscureText: true
//
// Q7: How are text inputs retrieved?
//     -> emailController.text.trim() and passwordController.text.trim()
