import 'package:flutter/material.dart';

class AppRadius {
  AppRadius._();

 
  static const double xs = 4;
  static const double sm = 8;
  static const double md = 12;
  static const double lg = 16;
  static const double xl = 20;
  static const double xxl = 24;
  static const double round = 100;


  static const BorderRadius radiusXS =
      BorderRadius.all(Radius.circular(xs));

  static const BorderRadius radiusSM =
      BorderRadius.all(Radius.circular(sm));

  static const BorderRadius radiusMD =
      BorderRadius.all(Radius.circular(md));

  static const BorderRadius radiusLG =
      BorderRadius.all(Radius.circular(lg));

  static const BorderRadius radiusXL =
      BorderRadius.all(Radius.circular(xl));

  static const BorderRadius radiusXXL =
      BorderRadius.all(Radius.circular(xxl));

  static const BorderRadius circular =
      BorderRadius.all(Radius.circular(round));
}