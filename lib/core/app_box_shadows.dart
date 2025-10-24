import 'package:flutter/material.dart';
class AppBoxShadows {
  static final BoxShadow boxShadow= BoxShadow(
    blurRadius: 15,
    spreadRadius: 0,
    color: Colors.black.withValues(alpha: 0.25),
    offset: Offset(4, 4),
  );
}