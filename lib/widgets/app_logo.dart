import 'package:flutter/material.dart';

/// Логотип застосунку. Якщо файл assets/logo.png недоступний,
/// замість нього показується іконка.
class AppLogo extends StatelessWidget {
  const AppLogo({super.key, this.size = 96});

  final double size;

  @override
  Widget build(BuildContext context) {
    return ClipOval(
      child: Image.asset(
        'assets/logo.png',
        width: size,
        height: size,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) {
          return CircleAvatar(
            radius: size / 2,
            backgroundColor: Theme.of(context).colorScheme.primary,
            child: Icon(Icons.lock, size: size / 2, color: Colors.white),
          );
        },
      ),
    );
  }
}
