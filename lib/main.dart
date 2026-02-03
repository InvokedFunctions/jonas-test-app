import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'core/services/api_service.dart';
import 'data/repositories/post_repository.dart';
import 'providers/post_provider.dart';
import 'ui/screens/post_list_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => PostProvider(
        PostRepository(ApiService()),
      )..loadData(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Flutter POC',
        home: const PostListScreen(),
      ),
    );
  }
}
