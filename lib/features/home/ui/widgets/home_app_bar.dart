import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:taskati/features/auth/logic/auth_cubit.dart';
import 'package:taskati/core/utils/app_colors.dart';
import 'package:taskati/core/utils/app_images.dart';
import 'package:taskati/core/utils/app_strings.dart';
import 'package:taskati/core/utils/app_text_style.dart';
import 'package:taskati/core/utils/auth_guard.dart';
import 'package:taskati/features/profile/ui/profile_screen.dart';

class HomeAppBar extends StatelessWidget {
  const HomeAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    final user = context.currentUser;

    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                AppStrings.userName(user?.name ?? "User"),
                style: AppTextStyle.fontStyle20Bold.copyWith(
                  color: AppColors.first,
                ),
              ),
              Text(
                AppStrings.congrats,
                style: AppTextStyle.fontStyle20Bold.copyWith(
                  fontWeight: FontWeight.normal,
                ),
              ),
            ],
          ),
        ),
    
        // Logout Button
        IconButton(
          onPressed: () {
            showDialog(
              context: context,
              builder: (context) => AlertDialog(
                title: const Text('Logout'),
                content: const Text('Are you sure you want to logout?'),
                actions: [
                  TextButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text('Cancel'),
                  ),
                  ElevatedButton(
                    onPressed: () {
                      Navigator.pop(context);
                      context.read<AuthCubit>().logout();
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red,
                      foregroundColor: Colors.white,
                    ),
                    child: const Text('Logout'),
                  ),
                ],
              ),
            );
          },
          icon: const Icon(Icons.logout),
          tooltip: 'Logout',
        ),
        // Profile Avatar
        GestureDetector(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const ProfileScreen()),
            );
          },
          child: Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: AppColors.first, width: 3),
              image: DecorationImage(
                fit: BoxFit.cover,
                image: AssetImage(AppImages.profile),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
