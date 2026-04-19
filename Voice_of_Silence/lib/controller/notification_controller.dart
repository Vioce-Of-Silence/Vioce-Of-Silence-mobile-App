// import 'package:get/get.dart';
// import '../models/notification_model.dart';
//
// /// Notification Controller using GetX
// class NotificationController extends GetxController {
//   // Observable list of notifications
//   final RxList<NotificationModel> notifications = <NotificationModel>[].obs;
//
//   // Observable unread count
//   final RxInt unreadCount = 0.obs;
//
//   // Observable push notification enabled status
//   final RxBool isPushEnabled = true.obs;
//
//   @override
//   void onInit() {
//     super.onInit();
//     loadNotifications();
//     loadPushStatus();
//   }
//
//   /// Load notifications from storage
//   Future<void> loadNotifications() async {
//     try {
//       final loadedNotifications =
//       await NotificationService.getNotificationHistory();
//       notifications.value = loadedNotifications;
//       updateUnreadCount();
//     } catch (e) {
//       print('Error loading notifications: $e');
//     }
//   }
//
//   /// Update unread count
//   void updateUnreadCount() {
//     unreadCount.value = notifications.where((n) => !n.isRead).length;
//   }
//
//   /// Mark notification as read
//   Future<void> markAsRead(String notificationId) async {
//     try {
//       await NotificationService.markAsRead(notificationId);
//
//       // Update local list
//       final index = notifications.indexWhere((n) => n.id == notificationId);
//       if (index != -1) {
//         notifications[index] = notifications[index].copyWith(isRead: true);
//         notifications.refresh();
//         updateUnreadCount();
//       }
//     } catch (e) {
//       print('Error marking notification as read: $e');
//     }
//   }
//
//   /// Mark all as read
//   Future<void> markAllAsRead() async {
//     try {
//       for (var notification in notifications) {
//         if (!notification.isRead) {
//           await NotificationService.markAsRead(notification.id);
//         }
//       }
//
//       // Update local list
//       notifications.value =
//           notifications.map((n) => n.copyWith(isRead: true)).toList();
//       updateUnreadCount();
//
//       Get.snackbar(
//         'Success',
//         'All notifications marked as read',
//         snackPosition: SnackPosition.BOTTOM,
//       );
//     } catch (e) {
//       print('Error marking all as read: $e');
//     }
//   }
//
//   /// Clear all notifications
//   Future<void> clearAllNotifications() async {
//     try {
//       await NotificationService.clearAllNotifications();
//       notifications.clear();
//       unreadCount.value = 0;
//
//       Get.snackbar(
//         'Success',
//         'All notifications cleared',
//         snackPosition: SnackPosition.BOTTOM,
//       );
//     } catch (e) {
//       print('Error clearing notifications: $e');
//       Get.snackbar(
//         'Error',
//         'Failed to clear notifications',
//         snackPosition: SnackPosition.BOTTOM,
//       );
//     }
//   }
//
//   /// Refresh notifications
//   Future<void> refreshNotifications() async {
//     await loadNotifications();
//   }
//
//   /// Load push notification status
//   Future<void> loadPushStatus() async {
//     try {
//       isPushEnabled.value =
//       await NotificationService.isPushNotificationsEnabled();
//     } catch (e) {
//       print('Error loading push status: $e');
//     }
//   }
//
//   /// Toggle push notifications
//   Future<void> togglePushNotifications(bool enabled) async {
//     try {
//       await NotificationService.setPushNotificationsEnabled(enabled);
//       isPushEnabled.value = enabled;
//
//       Get.snackbar(
//         'Success',
//         enabled ? 'Push notifications enabled' : 'Push notifications disabled',
//         snackPosition: SnackPosition.BOTTOM,
//       );
//     } catch (e) {
//       print('Error toggling push notifications: $e');
//       Get.snackbar(
//         'Error',
//         'Failed to update notification settings',
//         snackPosition: SnackPosition.BOTTOM,
//       );
//     }
//   }
//
//   /// Set user for targeted notifications
//   Future<void> setUser(String userId) async {
//     try {
//       await NotificationService.setUserId(userId);
//     } catch (e) {
//       print('Error setting user: $e');
//     }
//   }
//
//   /// Logout user
//   Future<void> logoutUser() async {
//     try {
//       await NotificationService.logoutUser();
//       notifications.clear();
//       unreadCount.value = 0;
//     } catch (e) {
//       print('Error logging out user: $e');
//     }
//   }
//
//   /// Add user tags for segmentation
//   Future<void> addUserTags(Map<String, String> tags) async {
//     try {
//       await NotificationService.addTags(tags);
//     } catch (e) {
//       print('Error adding tags: $e');
//     }
//   }
// }
