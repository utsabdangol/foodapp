enum NotificationType { order, offer }

class Notification {
  final NotificationType type;
  final String message;
  final DateTime date;

  Notification({required this.message, required this.date, required this.type});
}

final List<Notification> notificationList = [
  Notification(
    message: 'new message 1',
    date: DateTime.now(),
    type: NotificationType.order,
  ),
  Notification(
    message: 'new message 2',
    date: DateTime.now(),
    type: NotificationType.order,
  ),
  Notification(
    message: 'new message 30 percent off',
    date: DateTime.now(),
    type: NotificationType.offer,
  ),
];
