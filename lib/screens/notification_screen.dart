import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_villanueva_1/widgets/notification.dart';
import 'package:material_ui/material_ui.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const notifications = [
      (
        name: 'Max Verstappen',
        post: 'Red Bull RB21',
        description: 'Just finished another practice session.',
      ),
      (
        name: 'Yuki Tsunoda',
        post: 'Red Bull RB21',
        description: 'Ready for the next race weekend.',
      ),
      (
        name: 'Charles Leclerc',
        post: 'Ferrari SF-25',
        description: 'The team is making strong progress.',
      ),
      (
        name: 'Lewis Hamilton',
        post: 'Ferrari SF-25',
        description: 'Great work from everyone in the garage.',
      ),
      (
        name: 'Lando Norris',
        post: 'McLaren MCL39',
        description: 'Happy with the latest setup changes.',
      ),
      (
        name: 'Oscar Piastri',
        post: 'McLaren MCL39',
        description: 'Focused on improving every lap.',
      ),
      (
        name: 'George Russell',
        post: 'Mercedes W16',
        description: 'The car felt competitive today.',
      ),
      (
        name: 'Kimi Antonelli',
        post: 'Mercedes W16',
        description: 'Thanks to everyone for the support.',
      ),
      (
        name: 'Fernando Alonso',
        post: 'Aston Martin AMR25',
        description: 'There is more performance to unlock.',
      ),
      (
        name: 'Lance Stroll',
        post: 'Aston Martin AMR25',
        description: 'Looking forward to qualifying.',
      ),
    ];

    return Container(
      color: Colors.white,
      width: ScreenUtil().screenWidth,
      child: ListView.separated(
        itemCount: notifications.length,
        itemBuilder: (context, index) {
          final notification = notifications[index];
          return NotificationWidget(
            name: notification.name,
            post: notification.post,
            description: notification.description,
          );
        },
        separatorBuilder: (context, index) => const Divider(height: 1),
      ),
    );
  }
}
