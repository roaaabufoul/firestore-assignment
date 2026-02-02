import 'package:assignment/data/data_controller.dart';
import 'package:assignment/screens/show_data_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

class RegisterScreen extends StatelessWidget {
   RegisterScreen({super.key});

   final controller = Get.put(DataController());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Register')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                children: [
                  Text(
                    'Enter your data!',
                    style: TextStyle(
                      fontSize: 22,
                      color: Colors.black.withOpacity(0.6),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 15),
            // register form to enter the data
            Form(
              key: controller.formKey,
              child: Column(
                spacing: 15,
                children: [
                  // email
                  TextFormField(
                    controller: controller.emailController,
                    validator: (value) => validateEmail(value),
                    decoration: InputDecoration(
                      hint: Text('Email'),
                      prefixIcon: Icon(Icons.mail),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                    ),
                  ),
                  // name
                  TextFormField(
                      controller: controller.nameController,
                    validator: (value) =>
                        value!.isNotEmpty ? null : 'name is required',
                    decoration: InputDecoration(
                      hint: Text('FullName'),
                      prefixIcon: Icon(Icons.person),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                    ),
                  ),
                  // phone
                  TextFormField(
                    controller: controller.phoneController,
                    validator: (value) =>
                        value!.isNotEmpty ? null : 'phone is required',
                    decoration: InputDecoration(
                      hint: Text('Phone'),
                      prefixIcon: Icon(Icons.phone),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 20),
            Obx(
              ()=> ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.black87,
                  foregroundColor: Colors.white,
                  padding: EdgeInsets.symmetric(horizontal: 140, vertical: 15),
                ),
                onPressed: controller.isLoading.value ? null : controller.saveUser,
                child: controller.isLoading.value
                    ? const SizedBox(height: 18, width: 18, child: CircularProgressIndicator(strokeWidth: 2))
                    : const Text('Register'),
              ),
            ),
            SizedBox(height: 10),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.black87.withOpacity(0.7),
                foregroundColor: Colors.white,
                padding: EdgeInsets.symmetric(horizontal: 135, vertical: 15),
              ),
              onPressed: () => Get.to(()=> ShowDataScreen()),
              child: Text('Show data'),
            ),
          ],
        ),
      ),
    );
  }

  static String? validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return 'Email is required.';
    }
    // Regular expression for email validation
    final emailRegExp = RegExp(r'^[\w\.-]+@([\w\-]+\.)+[\w\-]{2,4}$');
    if (!emailRegExp.hasMatch(value)) {
      return 'Invalid email address';
    }
    return null;
  }
}
