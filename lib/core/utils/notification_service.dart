import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/timezone.dart' as tz;
import 'package:timezone/data/latest.dart' as tz;

class NotificationService {
  static final NotificationService _instance = NotificationService._internal();
  factory NotificationService() => _instance;
  NotificationService._internal();

  final FlutterLocalNotificationsPlugin _notifications = FlutterLocalNotificationsPlugin();

  Future<void> initialize() async {
    tz.initializeTimeZones();

    const androidSettings = AndroidInitializationSettings('@mipmap/ic_launcher');
    const iosSettings = DarwinInitializationSettings(
      requestAlertPermission: true,
      requestBadgePermission: true,
      requestSoundPermission: true,
    );

    const initSettings = InitializationSettings(
      android: androidSettings,
      iOS: iosSettings,
    );

    await _notifications.initialize(
      initSettings,
      onDidReceiveNotificationResponse: _onNotificationTapped,
    );
  }

  void _onNotificationTapped(NotificationResponse response) {
    // Aqui você pode navegar para a tela apropriada
    // baseado no payload da notificação
  }

  Future<void> requestPermissions() async {
    final androidPlugin = _notifications.resolvePlatformSpecificImplementation<
        AndroidFlutterLocalNotificationsPlugin>();
    
    await androidPlugin?.requestNotificationsPermission();

    final iosPlugin = _notifications.resolvePlatformSpecificImplementation<
        IOSFlutterLocalNotificationsPlugin>();
    
    await iosPlugin?.requestPermissions(
      alert: true,
      badge: true,
      sound: true,
    );
  }

  // Agendar notificação de medicação
  Future<void> scheduleMedicationNotification({
    required int id,
    required String petName,
    required String medicationName,
    required DateTime scheduledTime,
  }) async {
    const androidDetails = AndroidNotificationDetails(
      'medication_channel',
      'Medicações',
      channelDescription: 'Notificações de medicações',
      importance: Importance.high,
      priority: Priority.high,
    );

    const iosDetails = DarwinNotificationDetails(
      presentAlert: true,
      presentBadge: true,
      presentSound: true,
    );

    const details = NotificationDetails(
      android: androidDetails,
      iOS: iosDetails,
    );

    await _notifications.zonedSchedule(
      id,
      'Hora da medicação',
      '$petName - $medicationName',
      tz.TZDateTime.from(scheduledTime, tz.local),
      details,
      androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
      uiLocalNotificationDateInterpretation:
          UILocalNotificationDateInterpretation.absoluteTime,
      payload: 'medication:$id',
    );
  }

  // Agendar notificação de vacina
  Future<void> scheduleVaccineNotification({
    required int id,
    required String petName,
    required String vaccineName,
    required DateTime scheduledDate,
    int daysBefore = 7,
  }) async {
    final notificationDate = scheduledDate.subtract(Duration(days: daysBefore));

    const androidDetails = AndroidNotificationDetails(
      'vaccine_channel',
      'Vacinas',
      channelDescription: 'Lembretes de vacinas',
      importance: Importance.high,
      priority: Priority.high,
    );

    const iosDetails = DarwinNotificationDetails(
      presentAlert: true,
      presentBadge: true,
      presentSound: true,
    );

    const details = NotificationDetails(
      android: androidDetails,
      iOS: iosDetails,
    );

    await _notifications.zonedSchedule(
      id,
      'Lembrete de vacina',
      '$petName - $vaccineName está próxima',
      tz.TZDateTime.from(notificationDate, tz.local),
      details,
      androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
      uiLocalNotificationDateInterpretation:
          UILocalNotificationDateInterpretation.absoluteTime,
      payload: 'vaccine:$id',
    );
  }

  // Cancelar notificação
  Future<void> cancelNotification(int id) async {
    await _notifications.cancel(id);
  }

  // Cancelar todas as notificações
  Future<void> cancelAllNotifications() async {
    await _notifications.cancelAll();
  }

  // Agendar notificações recorrentes de medicação
  Future<void> scheduleDailyMedicationNotifications({
    required int medicationId,
    required String petName,
    required String medicationName,
    required List<String> schedule, // ["08:00", "20:00"]
    required DateTime startDate,
    required DateTime endDate,
  }) async {
    for (int i = 0; i < schedule.length; i++) {
      final timeParts = schedule[i].split(':');
      final hour = int.parse(timeParts[0]);
      final minute = int.parse(timeParts[1]);

      var notificationDate = DateTime(
        startDate.year,
        startDate.month,
        startDate.day,
        hour,
        minute,
      );

      // Agendar para cada dia até a data final
      while (notificationDate.isBefore(endDate)) {
        if (notificationDate.isAfter(DateTime.now())) {
          final notificationId = medicationId * 1000 + i * 100 + notificationDate.day;
          
          await scheduleMedicationNotification(
            id: notificationId,
            petName: petName,
            medicationName: medicationName,
            scheduledTime: notificationDate,
          );
        }
        
        notificationDate = notificationDate.add(const Duration(days: 1));
      }
    }
  }
}
