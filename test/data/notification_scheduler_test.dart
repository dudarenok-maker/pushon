import 'package:flutter_test/flutter_test.dart';
import 'package:pushon/data/notification_scheduler.dart';

void main() {
  test('iOS is initialised without a cold permission prompt', () {
    // Missing iOS settings makes the plugin throw at boot on iOS; requesting
    // at init would skip the onboarding explainer the spec requires.
    final ios = NotificationScheduler.initSettings.iOS;
    expect(ios, isNotNull);
    expect(ios!.requestAlertPermission, isFalse);
    expect(ios.requestBadgePermission, isFalse);
    expect(ios.requestSoundPermission, isFalse);
  });
}
