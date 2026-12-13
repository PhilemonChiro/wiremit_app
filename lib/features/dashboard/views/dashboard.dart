import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:wm_ui/wm_ui.dart';

class Dashboard extends StatefulWidget {
  const Dashboard({super.key});

  @override
  State<Dashboard> createState() => _HomeState();
}

class _HomeState extends State<Dashboard> {
  final greeting = 'Good morning';
  final 
  @override
  Widget build(BuildContext context) {
    final colors = context.wmColors;
    return Scaffold(
      appBar: AppBar(
        // backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Column(children: [
          Text('Good morning'), 
          Text('Dashboard')
        ]),
        leading: Avatar('RM'),
      ),
      body: Center(
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: .center,
            spacing: WmSpacing.lg,
            children: [],
          ),
        ),
      ),
    );
  }
}
