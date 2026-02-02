import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class DataController extends GetxController {
  static DataController get instance => Get.find();

  final formKey = GlobalKey<FormState>();
  final emailController = TextEditingController();
  final nameController = TextEditingController();
  final phoneController = TextEditingController();

  final firestore = FirebaseFirestore.instance;

  // Loading state
  final isLoading = false.obs;

  //  save user's data to the firestore

  Future<void> saveUser() async {
    if (!formKey.currentState!.validate()) return;
    isLoading.value = true;

    try {
      await firestore.collection('users').add({
        'email': emailController.text.trim(),
        'fullName': nameController.text.trim(),
        'phone': phoneController.text.trim(),
      });
      Get.snackbar(
        'Success',
        'User saved to firestore',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor:Colors.black87.withOpacity(0.7),
      );
      isLoading.value = false;

      clearFields();
    } catch (e) {
      Get.snackbar(
        'Error',
        'Failed :$e',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
      );
    } finally {
      isLoading.value = false;
    }
  }

  // Get users
  Future<QuerySnapshot> getUsers() {
    return firestore.collection('users').get();
  }

  // Delete user
  Future<void> deleteUser(String docId) async {
    await firestore.collection('users').doc(docId).delete();
    Get.snackbar(
      'Done',
      'User deleted successfully',
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Colors.black87.withOpacity(0.7),
    );
  }

  void clearFields() {
    emailController.clear();
    nameController.clear();
    phoneController.clear();
  }
}
