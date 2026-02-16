import 'package:flutter/material.dart';
import 'package:flutter_isolate_sample/mixins/home_page_mixin.dart';
import 'package:flutter_isolate_sample/widgets/movies_list.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> with HomePageMixin {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _appBar(),
      body: _body(),
    );
  }

  AppBar _appBar() {
    return AppBar(
      bottom: PreferredSize(
        preferredSize: const Size.fromHeight(30),
        child: Padding(
          padding: const EdgeInsets.only(bottom: 8.0),
          child: Row(
            spacing: 20,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              TextButton(
                style: FilledButton.styleFrom(foregroundColor: Colors.red),
                onPressed: loading ? null : loadMoviesWithoutIsolate,
                child: const Text('Load without Isolate'),
              ),
              TextButton(
                onPressed: loading ? null : loadMoviesWithIsolate,
                child: const Text('Load with Isolate'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _body() => loading ? CircularProgressIndicator() : MoviesList(movies: movies);
}
