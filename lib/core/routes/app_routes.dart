import 'package:flutter/material.dart';
import '../../screens/onboarding/onboarding_screen.dart';
import '../../screens/auth/sign_in_screen.dart';
import '../../screens/dashboard/dashboard_screen.dart';
import '../../screens/tasks/add_task_screen.dart';
import '../../screens/calendar/calendar_screen.dart';
import '../../screens/insights/insights_screen.dart';
import '../../screens/settings/settings_screen.dart';
import '../../screens/tasks/task_details_screen.dart';

class AppRoutes {
  static const String onboarding = '/';
  static const String signIn = '/sign-in';
  static const String dashboard = '/dashboard';
  static const String addTask = '/add-task';
  static const String calendar = '/calendar';
  static const String insights = '/insights';
  static const String settings = '/settings';
  static const String taskDetails = '/task-details';

  static Map<String, WidgetBuilder> get routes => {
        onboarding: (context) => const OnboardingScreen(),
        signIn: (context) => const SignInScreen(),
        dashboard: (context) => const DashboardScreen(),
        addTask: (context) => const AddTaskScreen(),
        calendar: (context) => const CalendarScreen(),
        insights: (context) => const InsightsScreen(),
        settings: (context) => const SettingsScreen(),
        taskDetails: (context) => const TaskDetailsScreen(),
      };
}
