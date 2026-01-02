import 'package:flutter/material.dart';
import '../../design_system/design_system.dart';

class H1 extends StatelessWidget {
  final String text;
  final Color? color;
  final TextAlign? textAlign;
  final int? maxLines;

  const H1(this.text, {super.key, this.color, this.textAlign, this.maxLines});

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: AppTypography.h1.copyWith(color: color),
      textAlign: textAlign,
      maxLines: maxLines,
      overflow: maxLines != null ? TextOverflow.ellipsis : null,
    );
  }
}

class H2 extends StatelessWidget {
  final String text;
  final Color? color;
  final TextAlign? textAlign;
  final int? maxLines;

  const H2(this.text, {super.key, this.color, this.textAlign, this.maxLines});

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: AppTypography.h2.copyWith(color: color),
      textAlign: textAlign,
      maxLines: maxLines,
      overflow: maxLines != null ? TextOverflow.ellipsis : null,
    );
  }
}

class H3 extends StatelessWidget {
  final String text;
  final Color? color;
  final TextAlign? textAlign;
  final int? maxLines;

  const H3(this.text, {super.key, this.color, this.textAlign, this.maxLines});

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: AppTypography.h3.copyWith(color: color),
      textAlign: textAlign,
      maxLines: maxLines,
      overflow: maxLines != null ? TextOverflow.ellipsis : null,
    );
  }
}

class Subtitle extends StatelessWidget {
  final String text;
  final Color? color;
  final TextAlign? textAlign;
  final int? maxLines;

  const Subtitle(this.text, {super.key, this.color, this.textAlign, this.maxLines});

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: AppTypography.subtitle1.copyWith(color: color),
      textAlign: textAlign,
      maxLines: maxLines,
      overflow: maxLines != null ? TextOverflow.ellipsis : null,
    );
  }
}

class BodyText extends StatelessWidget {
  final String text;
  final Color? color;
  final TextAlign? textAlign;
  final int? maxLines;

  const BodyText(this.text, {super.key, this.color, this.textAlign, this.maxLines});

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: AppTypography.body1.copyWith(color: color),
      textAlign: textAlign,
      maxLines: maxLines,
      overflow: maxLines != null ? TextOverflow.ellipsis : null,
    );
  }
}

class Caption extends StatelessWidget {
  final String text;
  final Color? color;
  final TextAlign? textAlign;
  final int? maxLines;

  const Caption(this.text, {super.key, this.color, this.textAlign, this.maxLines});

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: AppTypography.caption.copyWith(color: color),
      textAlign: textAlign,
      maxLines: maxLines,
      overflow: maxLines != null ? TextOverflow.ellipsis : null,
    );
  }
}
