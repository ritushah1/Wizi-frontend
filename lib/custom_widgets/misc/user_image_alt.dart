import 'package:flutter/material.dart';

Widget UserImageAlt(String name, double size, {double? radius = null}) {
  return CircleAvatar(
    radius: radius,
    backgroundColor: const Color(0xFFeceff1),
    foregroundColor: Colors.black,
    child: Text(
      "${getInitials(name).toUpperCase()}",
      style: TextStyle(
        fontSize: size,
        fontWeight: FontWeight.bold,
      ),
    ),
  );
}

String getInitials(String fullName) {
  // List of common prefixes
  List<String> prefixes = ['Mr.', 'Ms.', 'Mrs.', 'Dr.', 'Prof.'];

  // Remove text within parentheses
  fullName = fullName.replaceAll(RegExp(r'\s*\(.*?\)\s*'), '').trim();

  if (fullName.isEmpty) return '';

  // Split the full name by spaces and remove empty parts
  List<String> nameParts = fullName.split(' ').where((part) => part.isNotEmpty).toList();

  // Check and remove the prefix if present
  if (nameParts.isNotEmpty && prefixes.contains(nameParts.first)) {
    nameParts.removeAt(0);
  }

  if (nameParts.isEmpty) return '';

  // Extract initials
  String firstInitial = nameParts.first[0].toUpperCase();

  if (nameParts.length == 1) {
    return firstInitial;
  }

  String lastInitial = nameParts.last[0].toUpperCase();

  return firstInitial + lastInitial;
}
