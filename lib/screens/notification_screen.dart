import 'dart:async';

import 'package:flutter/material.dart';
import 'package:stream_controller/components/notification_badge.dart';
import 'package:stream_controller/components/notification_list.dart';
import 'package:stream_controller/services/notification_service.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  final NotificationService _notificationService = NotificationService();
  int _counter = 0;

  @override
  void initState() {
    super.initState();

    Timer.periodic(Duration(seconds: 60), (timer) {
      _counter++;
      _notificationService
          .addNotification(_counter); 
    });
  }

  @override
  void dispose() {
    _notificationService.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Notificaciones en tiempo real'),
        actions: [
          NotificationBadge(notificationService: _notificationService),
        ],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Notificaciones recibidas:',
              style: TextStyle(fontSize: 20),
            ),
            NotificationList(notificationService: _notificationService),
          ],
        ),
      ),
    );
  }
}
