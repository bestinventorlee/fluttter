import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'First App',
      theme: ThemeData(
        // colorSchemeSeed: Material Design 3에서 도입된 기능으로
        // seed 색상을 기반으로 전체 색상 팔레트를 자동 생성합니다.
        // 이렇게 생성된 색상은 Theme.of(context).colorScheme으로 접근 가능합니다.
        colorSchemeSeed: Colors.blue,
      ),
      home: const MyHomePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    // Theme.of(context) 메서드는 플러터 위젯 트리에서
    // 가장 가까운 Theme 위젯을 찾아서 반환합니다.
    // 이 메서드를 사용하면 현재 위젯 트리에 적용된
    // ThemeData 위젯에서 테마 값을 가져올 수 있습니다.
    return Scaffold(
      appBar: AppBar(
        title: const Text('My First App'),
        // Theme.of(context)를 통해 colorScheme에 접근
        backgroundColor: Theme.of(context).colorScheme.primaryContainer,
        elevation: 2,
      ),
      body: const Center(
        child: Text(
          'Hello',
          style: TextStyle(
            fontSize: 20,
            color: Colors.black87,
            fontWeight: FontWeight.normal,
          ),
        ),
      ),
      backgroundColor: Colors.grey[100], // 연한 회색 배경
    );
  }
}
