import 'package:flutter/material.dart';
import '../../core/routes/app_routes.dart';
import '../../core/constants/app_colors.dart';
import '../../widgets/cosmic_background.dart';
import '../../widgets/glass_container.dart';

class SignInScreen extends StatelessWidget {
  const SignInScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CosmicBackground(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: AppColors.deepSpace,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: AppColors.nebula),
                    boxShadow: [
                      BoxShadow(color: AppColors.hyperBlue.withOpacity(0.15), blurRadius: 30)
                    ]
                  ),
                  child: const Icon(Icons.star, color: AppColors.starGlow, size: 40),
                ),
                const SizedBox(height: 24),
                Text('ManageX', style: Theme.of(context).textTheme.displayMedium),
                const SizedBox(height: 8),
                Text('Initialize cosmic command sequence.', style: Theme.of(context).textTheme.bodyMedium),
                const SizedBox(height: 40),
                GlassContainer(
                  padding: const EdgeInsets.all(32),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('EMAIL DESIGNATION', style: Theme.of(context).textTheme.labelSmall),
                      const SizedBox(height: 8),
                      TextFormField(
                        decoration: const InputDecoration(
                          prefixIcon: Icon(Icons.alternate_email, color: AppColors.outline),
                          hintText: '@ commander@managex.space',
                        ),
                      ),
                      const SizedBox(height: 24),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text('ACCESS CODE', style: Theme.of(context).textTheme.labelSmall),
                          const Text('Recover?', style: TextStyle(color: AppColors.hyperBlue, fontSize: 13)),
                        ],
                      ),
                      const SizedBox(height: 8),
                      TextFormField(
                        obscureText: true,
                        decoration: const InputDecoration(
                          prefixIcon: Icon(Icons.lock, color: AppColors.outline),
                          suffixIcon: Icon(Icons.visibility_off, color: AppColors.outline),
                          hintText: '••••••••',
                        ),
                      ),
                      const SizedBox(height: 24),
                      Row(
                        children: [
                          Switch(
                            value: true, 
                            onChanged: (v) {},
                            activeColor: AppColors.hyperBlue,
                          ),
                          const Text('Maintain connection', style: TextStyle(color: AppColors.onSurfaceVariant)),
                        ],
                      ),
                      const SizedBox(height: 32),
                      ElevatedButton(
                        onPressed: () {
                          Navigator.pushReplacementNamed(context, AppRoutes.dashboard);
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.hyperBlue,
                          minimumSize: const Size(double.infinity, 56),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                        ),
                        child: const Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text('Engage', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white)),
                            SizedBox(width: 8),
                            Icon(Icons.rocket_launch, color: Colors.white),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 40),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text('New to the station? ', style: TextStyle(color: AppColors.onSurfaceVariant)),
                    GestureDetector(
                      onTap: () {},
                      child: const Text('Request Access', style: TextStyle(color: AppColors.hyperBlue, fontWeight: FontWeight.bold)),
                    )
                  ],
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
