import 'package:flutter/material.dart';
import '../models/club_model.dart';
import '../constants/colors.dart';

class ClubCard extends StatelessWidget {
  final ClubModel club;
  final VoidCallback onTap;

  const ClubCard({required this.club, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Card(
        elevation: 2,
        child: Container(
          width: 160,
          padding: EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CircleAvatar(child: Text(club.name.substring(0,1)), backgroundColor: AppColors.primary),
              SizedBox(height: 8),
              Text(club.name, style: TextStyle(fontWeight: FontWeight.bold)),
              SizedBox(height: 6),
              Text('${club.members} members', style: TextStyle(color: AppColors.muted, fontSize: 12)),
              SizedBox(height: 8),
              Chip(label: Text(club.category), backgroundColor: Colors.grey.shade100)
            ],
          ),
        ),
      ),
    );
  }
}
