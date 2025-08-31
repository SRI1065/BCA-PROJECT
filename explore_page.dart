import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'bizzconnect.dart';

class ExplorePage extends StatelessWidget {
  const ExplorePage({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => BizzConnectData(),
      child: const BizzConnectHomePage(),
    );
  }
}
