import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class LottieNavIcon extends StatefulWidget {
  final String assetPath;
  final bool isSelected;
  final IconData fallbackIcon;

  const LottieNavIcon({
    Key? key,
    required this.assetPath,
    required this.isSelected,
    required this.fallbackIcon,
  }) : super(key: key);

  @override
  State<LottieNavIcon> createState() => _LottieNavIconState();
}

class _LottieNavIconState extends State<LottieNavIcon>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  bool _showIcon = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 1200),
      vsync: this,
    );

    _controller.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        setState(() {
          _showIcon = true;
        });
      }
    });
  }

  @override
  void didUpdateWidget(LottieNavIcon oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isSelected && !oldWidget.isSelected) {
      setState(() {
        _showIcon = false;
      });
      _controller.forward(from: 0);
    } else if (!widget.isSelected) {
      setState(() {
        _showIcon = false;
      });
      _controller.reset();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 24,
      height: 24,
      child: widget.isSelected && _showIcon
          ? Icon(
              widget.fallbackIcon,
              size: 24,
              color: Colors.red,
            )
          : widget.isSelected
              ? Lottie.asset(
                  widget.assetPath,
                  controller: _controller,
                  repeat: false,
                  animate: true,
                )
              : Icon(
                  widget.fallbackIcon,
                  size: 24,
                  color: Colors.grey,
                ),
    );
  }
}
