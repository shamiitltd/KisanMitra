import 'package:flutter/material.dart';
import '../services/dummy_data.dart';
import '../widgets/comm_post.dart';

class CommunityScreen extends StatelessWidget {
  const CommunityScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Community'),
      ),
      body: ListView(
        children: [
          CommPost(post: DummyData.post),
        ],
      ),
    );
  }
}
