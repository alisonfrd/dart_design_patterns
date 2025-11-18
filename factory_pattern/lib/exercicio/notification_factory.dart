abstract class NotificationChannel {
  void send(String message);
}

class EmailNotification implements NotificationChannel {
  @override
  void send(String message) {
    print('Enviando EMAIL: $message');
  }
}

class SmsNotification implements NotificationChannel {
  @override
  void send(String message) {
    print('Enviando SMS: $message');
  }
}

class PushNotification implements NotificationChannel {
  @override
  void send(String message) {
    print('Enviando PUSH: $message');
  }
}

enum NotificationType { email, sms, push }

class NotificationFactory {
  static NotificationChannel create(NotificationType type) {
    switch (type) {
      case NotificationType.email:
        return EmailNotification();

      case NotificationType.sms:
        return SmsNotification();

      case NotificationType.push:
        return PushNotification();
    }
  }
}

main() {
  final type = NotificationType.email;
  final channel = NotificationFactory.create(type);
  channel.send('Olha amigos');
}
