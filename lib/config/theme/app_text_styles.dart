import 'package:flutter/material.dart';

abstract final class AppTextStyles {
  static const _base = TextStyle(fontFamily: 'Roboto');

  static final headline = _base.copyWith(fontSize: 24, fontWeight: FontWeight.bold);
  static final title = _base.copyWith(fontSize: 18, fontWeight: FontWeight.w600);
  static final body = _base.copyWith(fontSize: 14);
  static final caption = _base.copyWith(fontSize: 12, color: Colors.grey);
}
