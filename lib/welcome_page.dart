import 'package:flutter/material.dart';

import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shared_preferences/shared_preferences.dart';

class WelcomePage extends StatelessWidget {
  final VoidCallback onSignOut;
  const WelcomePage({super.key, required this.onSignOut});

  Future<String?> _getEmail() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('email');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF111B17),
      body: Center(
        child: FutureBuilder<String?>(
          future: _getEmail(),
          builder: (context, snapshot) {
            final email = snapshot.data ?? '';
            return Container(
              padding: EdgeInsets.all(32.w),
              decoration: BoxDecoration(
                color: Colors.black.withAlpha((0.7 * 255).toInt()),
                borderRadius: BorderRadius.circular(24.r),
                boxShadow: [
                  BoxShadow(
                    color: Colors.teal.withAlpha((0.15 * 255).toInt()),
                    blurRadius: 24.r,
                    offset: Offset(0, 8.h),
                  ),
                ],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Icon(
                    Icons.chat_bubble,
                    size: 72.sp,
                    color: const Color(0xFF25D366),
                  ),
                  SizedBox(height: 18.h),
                  Text(
                    'Welcome to WhatsApp!',
                    style: TextStyle(
                      fontSize: 28.sp,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  SizedBox(height: 10.h),
                  Text(
                    email.isNotEmpty ? email : 'No email found',
                    style: TextStyle(
                      fontSize: 18.sp,
                      color: Colors.teal,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(height: 18.h),
                  Divider(
                    color: Colors.teal.withAlpha((0.2 * 255).toInt()),
                    thickness: 1.h,
                    height: 24.h,
                  ),
                  SizedBox(height: 8.h),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.verified_user,
                        color: Colors.teal.shade200,
                        size: 20.sp,
                      ),
                      SizedBox(width: 8.w),
                      Text(
                        'You are signed in!',
                        style: TextStyle(
                          color: Colors.teal.shade200,
                          fontWeight: FontWeight.w500,
                          fontSize: 15.sp,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 18.h),
                  Container(
                    padding: EdgeInsets.all(16.w),
                    decoration: BoxDecoration(
                      color: Colors.teal.withAlpha((0.08 * 255).toInt()),
                      borderRadius: BorderRadius.circular(16.r),
                    ),
                    child: Column(
                      children: [
                        Text(
                          'Enjoy secure, fast, and private messaging with a WhatsApp-inspired experience.',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Colors.white70,
                            fontSize: 15.sp,
                          ),
                        ),
                        SizedBox(height: 8.h),
                        Text(
                          'Start chatting with your friends now!',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Colors.teal,
                            fontWeight: FontWeight.bold,
                            fontSize: 15.sp,
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 28.h),
                  ElevatedButton.icon(
                    onPressed: () async {
                      final prefs = await SharedPreferences.getInstance();
                      await prefs.setBool('loggedIn', false);
                      onSignOut();
                    },
                    icon: Icon(Icons.logout, color: Colors.white, size: 20.sp),
                    label: Text(
                      'Sign Out',
                      style: TextStyle(color: Colors.white, fontSize: 16.sp),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF25D366),
                      padding: EdgeInsets.symmetric(
                        horizontal: 32.w,
                        vertical: 16.h,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12.r),
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
