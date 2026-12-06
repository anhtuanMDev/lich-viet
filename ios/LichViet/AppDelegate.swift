import UIKit
import FirebaseCore

// React Native được khởi động trong SceneDelegate (UIScene lifecycle).
@main
class AppDelegate: UIResponder, UIApplicationDelegate {
  func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]? = nil
  ) -> Bool {
    // Crashlytics: chỉ khởi tạo khi đã thêm GoogleService-Info.plist (tải từ Firebase Console).
    // Chưa có file → bỏ qua, app vẫn chạy và phía JS tự thành no-op.
    if Bundle.main.path(forResource: "GoogleService-Info", ofType: "plist") != nil {
      FirebaseApp.configure()
    }

    return true
  }
}
