import 'package:flutter/material.dart';

class CustomSwitchListTile extends StatefulWidget {
  final String title;
  final bool value;
  final bool? isReverse;
  final ValueChanged<bool> onChanged;

  const CustomSwitchListTile({
    Key? key,
    required this.title,
    required this.value,
    required this.onChanged,
    this.isReverse,
  }) : super(key: key);

  @override
  _CustomSwitchListTileState createState() => _CustomSwitchListTileState();
}

class _CustomSwitchListTileState extends State<CustomSwitchListTile> {
  bool _value = false;

  @override
  void initState() {
    super.initState();
    _value = widget.value;
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: widget.isReverse == true
          ? MainAxisAlignment.start
          : MainAxisAlignment.spaceBetween,
      children: [
        Transform.scale(
          scale: 0.7,
          child: Switch(
            // title: Text(
            //   widget.title,
            //   style: TextStyle(color: Colors.black, fontSize: 12),
            // ),
            // controlAffinity: widget.isReverse == true
            //     ? ListTileControlAffinity.leading
            //     : ListTileControlAffinity.trailing,
            value: _value,
            // contentPadding: EdgeInsets.symmetric(horizontal: 1.0),
            onChanged: (value) {
              setState(() {
                _value = value;
                widget.onChanged(value);
              });
            },
          ),
        ),
        Text(
          widget.title,
          style: TextStyle(fontSize: 12),
        ),
      ],
    );
  }
}
