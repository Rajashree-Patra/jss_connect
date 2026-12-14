import 'package:flutter/material.dart';
import 'jss_contact_modal.dart';

void showJssSearchDialog(BuildContext context, Function(int) onNavigateTab) {
  showDialog(
    context: context,
    builder: (context) {
      final searchController = TextEditingController();
      return AlertDialog(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: const BorderSide(color: Color(0xFFC99619), width: 1.5),
        ),
        title: const Text(
          'Search JSS Connect',
          style: TextStyle(color: Color(0xFF78100D), fontWeight: FontWeight.bold, fontSize: 18),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: searchController,
              autofocus: true,
              style: const TextStyle(color: Color(0xFF1A1A1A)),
              decoration: InputDecoration(
                hintText: 'Type: admissions, circulars, exams, contact...',
                hintStyle: const TextStyle(color: Colors.grey),
                filled: true,
                fillColor: const Color(0xFFFAF8F3),
                contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: BorderSide.none),
              ),
              onSubmitted: (query) {
                Navigator.pop(context);
                handleSearchQuery(context, query, onNavigateTab);
              },
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel', style: TextStyle(color: Colors.grey)),
          ),
          ElevatedButton(
            onPressed: () {
              final query = searchController.text;
              Navigator.pop(context);
              handleSearchQuery(context, query, onNavigateTab);
            },
            style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF78100D), foregroundColor: Colors.white),
            child: const Text('Search', style: TextStyle(fontWeight: FontWeight.bold)),
          ),
        ],
      );
    },
  );
}

void handleSearchQuery(BuildContext context, String query, Function(int) onNavigateTab) {
  final q = query.toLowerCase().trim();
  if (q.contains('home')) {
    onNavigateTab(0);
    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Navigated to Home'), behavior: SnackBarBehavior.floating));
  } else if (q.contains('admission') || q.contains('fee') || q.contains('seat') || q.contains('ug') || q.contains('pg') || q.contains('course')) {
    onNavigateTab(1);
    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Navigated to Admissions Portal'), behavior: SnackBarBehavior.floating));
  } else if (q.contains('circular') || q.contains('update') || q.contains('notice') || q.contains('exam') || q.contains('vtu') || q.contains('event')) {
    onNavigateTab(2);
    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Navigated to Circulars & Updates'), behavior: SnackBarBehavior.floating));
  } else if (q.contains('contact') || q.contains('about') || q.contains('social') || q.contains('location') || q.contains('map') || q.contains('address')) {
    onNavigateTab(3);
    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Navigated to About & Contact'), behavior: SnackBarBehavior.floating));
    if (q.contains('contact') || q.contains('map') || q.contains('address')) {
      showJssContactModal(context);
    }
  } else {
    onNavigateTab(0);
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Showing results for "$query" on Home'), behavior: SnackBarBehavior.floating));
  }
}
