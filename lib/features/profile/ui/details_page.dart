import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:pegion/features/auth/controller/auth_controller.dart';
import 'package:pegion/features/auth/ui/filled_button.dart';
import 'package:pegion/features/chat/ui/text_button_filled.dart';

class DetailsPage extends StatefulWidget {
  DetailsPage({super.key});

  @override
  State<DetailsPage> createState() => _DetailsPageState();
}

class _DetailsPageState extends State<DetailsPage> {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final AuthController _authController = AuthController();
  final TextEditingController _nameController = TextEditingController();

  bool _isLoading = false;

  Future<void> _loadCurrentUserName() async {
    final uid = FirebaseAuth.instance.currentUser!.uid;
    final doc = await _firestore.collection('Users').doc(uid).get();
    final name = doc.data()?['name'] as String?;

    if (!mounted || name == null) return;

    setState(() {
      _nameController.text = name;
    });
  }

  Future<void> changeName(String name) async {
    final trimmed = name.trim();
    if (trimmed.isEmpty) return;

    setState(() => _isLoading = true);

    try {
      await Future.delayed(const Duration(milliseconds: 100)); 
      await _authController.changeName(trimmed);
    } finally {
      if (!mounted) return;
      setState(() => _isLoading = false);
    }
  }

  @override
  void initState() {
    super.initState();
    _loadCurrentUserName();
  }

  @override
  Widget build(BuildContext context) {
    String currentName = _nameController.text;
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 70,
        elevation: 0,
        centerTitle: true,
        title: Text(
          'Details',
          style: Theme.of(context).textTheme.headlineSmall,
        ),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(
            color: Theme.of(context).colorScheme.surfaceDim,
            height: 1,
          ),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              Text(
                'Display Name',
                style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                  fontVariations: [FontVariation('wght', 600)],
                  fontSize: 24,
                ),
              ),
              SizedBox(height: 10),
              TextButtonFilled(hint: currentName, controller: _nameController),
              SizedBox(height: 20),
              authButtonFilled(
                isLoading: _isLoading,
                onPressed: () => changeName(_nameController.text),
                text: 'Save',
              ),
            ],
          ),
        ),
      ),
    );
  }
}
