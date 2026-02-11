import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class Nav extends ConsumerWidget {
  const Nav({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(title: const Text('Navigation Screen')),
      body: const Center(child: Text('This is the navigation screen.')),
    );
  }
}
