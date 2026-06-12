import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/data/latest.dart' as tz;
import 'package:timezone/timezone.dart' as tz;

class NotificationService {
  static final FlutterLocalNotificationsPlugin _notificationsPlugin =
  FlutterLocalNotificationsPlugin();

  static Future<void> init() async {
    tz.initializeTimeZones();

    const AndroidInitializationSettings androidInit =
    AndroidInitializationSettings('@mipmap/ic_launcher');
    const InitializationSettings initSettings =
    InitializationSettings(android: androidInit);

    await _notificationsPlugin.initialize(initSettings);
  }

  static Future<void> requestPermissions() async {
    final androidImplementation = _notificationsPlugin
        .resolvePlatformSpecificImplementation<
        AndroidFlutterLocalNotificationsPlugin>();
    await androidImplementation?.requestNotificationsPermission();

    final iosImplementation = _notificationsPlugin
        .resolvePlatformSpecificImplementation<
        IOSFlutterLocalNotificationsPlugin>();
    await iosImplementation?.requestPermissions(
      alert: true,
      badge: true,
      sound: true,
    );
  }

  static Future<void> showScheduledNotification({
    required int id,
    required String title,
    required String body,
    required DateTime scheduledTime,
  }) async {
    await _notificationsPlugin.zonedSchedule(
      id,
      title,
      body,
      tz.TZDateTime.from(scheduledTime, tz.local),
      const NotificationDetails(
        android: AndroidNotificationDetails(
          'medicine_channel',
          'Medicine Reminders',
          channelDescription: 'Reminds you to take your medicines on time',
          importance: Importance.max,
          priority: Priority.high,
          playSound: true,
          icon: '@mipmap/ic_launcher',
        ),
      ),
      androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
      uiLocalNotificationDateInterpretation:
      UILocalNotificationDateInterpretation.absoluteTime,
      matchDateTimeComponents: DateTimeComponents.time,
    );
  }

  static Future<void> cancelNotification(int id) async {
    await _notificationsPlugin.cancel(id);
  }
}

/// =======================
/// 💊 MEDICINE REMINDER PAGE
/// =======================
class MedicineReminderPage extends StatefulWidget {
  const MedicineReminderPage({super.key});

  @override
  State<MedicineReminderPage> createState() => _MedicineReminderPageState();
}

class _MedicineReminderPageState extends State<MedicineReminderPage> {
  final List<Map<String, dynamic>> reminders = [];
  final TextEditingController medController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _initializeNotifications();
  }

  Future<void> _initializeNotifications() async {
    await NotificationService.init();
    await NotificationService.requestPermissions();

    // Small test to confirm setup
    await NotificationService.showScheduledNotification(
      id: 0,
      title: '🔔 Notifications Active',
      body: 'Your reminder system is ready!',
      scheduledTime: DateTime.now().add(const Duration(seconds: 3)),
    );
  }

  /// Add medicine reminder
  void addReminder() async {
    FocusScope.of(context).unfocus();
    final medicineName = medController.text.trim();

    if (medicineName.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter a medicine name')),
      );
      return;
    }

    print('🟢 Add button pressed for $medicineName');

    final time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );

    if (time == null) {
      print('⚠️ Time not selected');
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('No time selected')),
      );
      return;
    }

    final now = DateTime.now();
    final scheduledTime = DateTime(
      now.year,
      now.month,
      now.day,
      time.hour,
      time.minute,
    );

    final reminderTime = scheduledTime.isBefore(now)
        ? scheduledTime.add(const Duration(days: 1))
        : scheduledTime;

    try {
      await NotificationService.showScheduledNotification(
        id: reminders.length + 1,
        title: '💊 Medicine Reminder',
        body: 'Time to take $medicineName',
        scheduledTime: reminderTime,
      );
      print('✅ Notification scheduled for $medicineName');
    } catch (e) {
      print('❌ Notification scheduling failed: $e');
    }

    // Add the reminder to the list immediately
    setState(() {
      reminders.add({
        'id': reminders.length + 1,
        'medicine': medicineName,
        'time': time.format(context),
        'dateTime': reminderTime,
      });
      medController.clear();
    });

    print('✅ Added reminder: $medicineName at ${time.format(context)}');

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
            'Added reminder for $medicineName at ${time.format(context)}'),
        backgroundColor: Colors.green.shade700,
      ),
    );
  }

  /// Modify existing reminder time
  void modifyReminder(int index) async {
    final reminder = reminders[index];
    final newTime = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );

    if (newTime == null) return;

    final now = DateTime.now();
    final newDateTime = DateTime(
      now.year,
      now.month,
      now.day,
      newTime.hour,
      newTime.minute,
    );

    final reminderTime = newDateTime.isBefore(now)
        ? newDateTime.add(const Duration(days: 1))
        : newDateTime;

    await NotificationService.cancelNotification(reminder['id']);
    await NotificationService.showScheduledNotification(
      id: reminder['id'],
      title: '💊 Medicine Reminder (Updated)',
      body: 'Time to take ${reminder['medicine']}',
      scheduledTime: reminderTime,
    );

    setState(() {
      reminders[index]['time'] = newTime.format(context);
      reminders[index]['dateTime'] = reminderTime;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
            'Updated reminder for ${reminder['medicine']} to ${newTime.format(context)}'),
        backgroundColor: Colors.blue.shade700,
      ),
    );
  }

  /// Delete a reminder
  void deleteReminder(int index) async {
    final reminder = reminders[index];
    await NotificationService.cancelNotification(reminder['id']);

    setState(() => reminders.removeAt(index));

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Reminder deleted')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.green.shade50,
      appBar: AppBar(
        title: const Text('Medicine Reminders 💊'),
        backgroundColor: Colors.green.shade700,
        centerTitle: true,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: medController,
                    decoration: InputDecoration(
                      labelText: 'Medicine Name',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                ElevatedButton.icon(
                  icon: const Icon(Icons.add),
                  label: const Text('Add'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green.shade700,
                    foregroundColor: Colors.white,
                  ),
                  onPressed: addReminder,
                ),
              ],
            ),
          ),
          Expanded(
            child: reminders.isEmpty
                ? const Center(
              child: Text(
                'No reminders added yet 🕒',
                style: TextStyle(fontSize: 16, color: Colors.grey),
              ),
            )
                : ListView.builder(
              itemCount: reminders.length,
              itemBuilder: (context, index) {
                final reminder = reminders[index];
                return Card(
                  margin: const EdgeInsets.symmetric(
                      horizontal: 12, vertical: 6),
                  elevation: 3,
                  child: ListTile(
                    leading:
                    const Icon(Icons.alarm, color: Colors.green),
                    title: Text(
                      reminder['medicine'],
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Text('Time: ${reminder['time']}'),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon:
                          const Icon(Icons.edit, color: Colors.blue),
                          onPressed: () => modifyReminder(index),
                        ),
                        IconButton(
                          icon:
                          const Icon(Icons.delete, color: Colors.red),
                          onPressed: () => deleteReminder(index),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

/// =======================
/// 🚀 MAIN APP ENTRY POINT
/// =======================
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  tz.initializeTimeZones();
  await NotificationService.init();
  await NotificationService.requestPermissions();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Medicine Reminder',
      theme: ThemeData(
        colorSchemeSeed: Colors.green,
        useMaterial3: true,
      ),
      home: const MedicineReminderPage(),
    );
  }
}
