import 'package:flutter/material.dart';


abstract class const StatelessWidgetWithState({super.key})
    extends StatefulWidget {
  //
  void initState() {}

  void dispose() {}

  Widget build(BuildContext context);

  @override
  State<StatelessWidgetWithState> createState() =>
      _StatelessWidgetWithStateState();
}

class _StatelessWidgetWithStateState extends State<StatelessWidgetWithState> {
  @override
  void initState() {
    super.initState();
    widget.initState();
  }

  @override
  void dispose() {
    widget.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => widget.build(context);
}

