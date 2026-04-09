import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';
import '../../core/services/progress_service.dart';
import '../../core/services/notification_service.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  final ProgressService _progressService = ProgressService();
  final NotificationService _notificationService = NotificationService();
  double _fontSizeMultiplier = 1.0;
  bool _notificationsEnabled = false;
  TimeOfDay _notificationTime = const TimeOfDay(hour: 19, minute: 0);

  @override
  void initState() {
    super.initState();
    _fontSizeMultiplier = _progressService.getFontSizeMultiplier();
    _notificationsEnabled = _progressService.areNotificationsEnabled();
    _notificationTime = TimeOfDay(
      hour: _progressService.getNotificationHour(),
      minute: _progressService.getNotificationMinute(),
    );
  }

  void _updateFontSize(double value) {
    setState(() {
      _fontSizeMultiplier = value;
    });
    _progressService.setFontSizeMultiplier(value);
  }

  void _updateNotifications(bool value) async {
    setState(() {
      _notificationsEnabled = value;
    });
    await _progressService.setNotificationsEnabled(value);
    _scheduleOrCancelNotifications();
  }

  void _selectTime() async {
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: _notificationTime,
    );
    if (picked != null && picked != _notificationTime) {
      setState(() {
        _notificationTime = picked;
      });
      await _progressService.setNotificationTime(picked.hour, picked.minute);
      if (_notificationsEnabled) _scheduleOrCancelNotifications();
    }
  }

  void _scheduleOrCancelNotifications() {
    if (_notificationsEnabled) {
      _notificationService.scheduleDailyNotification(
        _notificationTime.hour, 
        _notificationTime.minute,
      );
    } else {
      _notificationService.cancelAllNotifications();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: AppBar(
        title: const Text('Settings'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSectionHeader('Appearance'),
            const SizedBox(height: 16),
            _buildFontSizeCard(),
            const SizedBox(height: 32),
            _buildSectionHeader('Notifications'),
            const SizedBox(height: 16),
            _buildNotificationCard(),
            const SizedBox(height: 32),
            _buildSectionHeader('About'),
            const SizedBox(height: 16),
            _buildAboutCard(),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Text(
      title.toUpperCase(),
      style: const TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.bold,
        color: AppTheme.subtitleColor,
        letterSpacing: 1.2,
      ),
    );
  }

  Widget _buildFontSizeCard() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 16,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(Icons.format_size_rounded, color: AppTheme.primaryColor),
              SizedBox(width: 12),
              Text(
                'Content Font Size',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: AppTheme.textColor,
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFFF1F5F9),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Text(
              'This is a preview of how the text will look in the content reader. Scale it up or down to your comfort.',
              style: TextStyle(
                fontSize: 16 * _fontSizeMultiplier,
                color: AppTheme.textColor,
              ),
            ),
          ),
          const SizedBox(height: 24),
          Row(
            children: [
              IconButton(
                icon: const Icon(Icons.remove_circle_outline_rounded),
                onPressed: _fontSizeMultiplier > 0.8 
                  ? () => _updateFontSize((_fontSizeMultiplier - 0.1).clamp(0.8, 1.5))
                  : null,
                color: AppTheme.primaryColor,
              ),
              Expanded(
                child: Slider(
                  value: _fontSizeMultiplier,
                  min: 0.8,
                  max: 1.5,
                  divisions: 7,
                  activeColor: AppTheme.primaryColor,
                  inactiveColor: AppTheme.primaryColor.withOpacity(0.1),
                  onChanged: _updateFontSize,
                ),
              ),
              IconButton(
                icon: const Icon(Icons.add_circle_outline_rounded),
                onPressed: _fontSizeMultiplier < 1.5
                  ? () => _updateFontSize((_fontSizeMultiplier + 0.1).clamp(0.8, 1.5))
                  : null,
                color: AppTheme.primaryColor,
              ),
            ],
          ),
          Center(
            child: Text(
              '${(_fontSizeMultiplier * 100).toInt()}%',
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                color: AppTheme.primaryColor,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNotificationCard() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 16,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          SwitchListTile(
            title: const Text(
              'Daily Reminder',
              style: TextStyle(fontWeight: FontWeight.bold, color: AppTheme.textColor),
            ),
            subtitle: const Text('Get notified to keep learning'),
            value: _notificationsEnabled,
            onChanged: _updateNotifications,
            activeColor: AppTheme.primaryColor,
            contentPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
          ),
          if (_notificationsEnabled) ...[
            const Divider(height: 1),
            ListTile(
              title: const Text('Reminder Time', style: TextStyle(color: AppTheme.textColor)),
              trailing: Text(
                _notificationTime.format(context),
                style: const TextStyle(
                  fontWeight: FontWeight.bold, 
                  color: AppTheme.primaryColor,
                  fontSize: 16,
                ),
              ),
              onTap: _selectTime,
              contentPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildAboutCard() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 16,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          _buildInfoRow(Icons.info_outline_rounded, 'Version', '1.0.0'),
          const Divider(height: 32),
          _buildInfoRow(Icons.code_rounded, 'Developer', 'DARSHAN AB'),
          const Divider(height: 32),
          _buildInfoRow(Icons.update_rounded, 'Last Updated', 'March 2026'),
        ],
      ),
    );
  }

  Widget _buildInfoRow(IconData icon, String label, String value) {
    return Row(
      children: [
        Icon(icon, size: 20, color: AppTheme.subtitleColor),
        const SizedBox(width: 12),
        Text(
          label,
          style: const TextStyle(
            fontSize: 16,
            color: AppTheme.textColor,
          ),
        ),
        const Spacer(),
        Text(
          value,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: AppTheme.primaryColor,
          ),
        ),
      ],
    );
  }
}
