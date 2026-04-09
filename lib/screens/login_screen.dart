import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../layout/dashboard_layout.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {

  final email = TextEditingController();
  final password = TextEditingController();

  bool loading = false;
Future login() async {

  setState(() {
    loading = true;
  });

 final res = await Supabase.instance.client
    .from("users")
    .select()
    .ilike("email", email.text.trim())
    .maybeSingle();

if (res == null) {
  print("EMAIL TIDAK ADA");
} else {
  if (res["password"].toString().trim() ==
      password.text.trim()) {

    if (res["role"].toString().trim() == "guru") {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => const DashboardLayout(),
        ),
      );
    }

  } else {
    print("PASSWORD SALAH");
  }
}

  setState(() {
    loading = false;
  });

}
  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: const Color(0xfff5f7fb),

      body: Center(
        child: Container(
          width: 420,
          padding: const EdgeInsets.all(40),

          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            boxShadow: const [
              BoxShadow(
                blurRadius:20,
                color: Colors.black12,
              )
            ],
          ),

          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [

              const Icon(
                Icons.school,
                size:50,
                color: Color(0xff3563E9),
              ),

              const SizedBox(height:20),

              const Text(
                "SIMMAS Login",
                style: TextStyle(
                  fontSize:24,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height:30),

              TextField(
                controller: email,
                decoration: InputDecoration(
                  labelText: "Email",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),

              const SizedBox(height:20),

              TextField(
                controller: password,
                obscureText: true,
                decoration: InputDecoration(
                  labelText: "Password",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),

              const SizedBox(height:25),

              SizedBox(
                width: double.infinity,

                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xff3563E9),
                    padding: const EdgeInsets.all(16),
                  ),

                  onPressed: loading ? null : login,

                  child: loading
                      ? const CircularProgressIndicator(
                          color: Colors.white,
                        )
                      : const Text("Login"),
                ),
              )

            ],
          ),
        ),
      ),
    );
  }
}