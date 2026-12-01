# Flutter Labs

## 1. Cài đặt môi trường

- Cài Flutter SDK và thêm thư mục `flutter/bin` vào biến môi trường `PATH`.
- Dự án đã được biên dịch bằng Flutter 3.47.6, Dart 3.13.5. Sử dụng bộ Flutter có Dart tương thích với yêu cầu `^3.13.5` trong `pubspec.yaml`.
- Cài Android Studio và hai plugin **Flutter**, **Dart** trong **Settings → Plugins**.
- Trong **SDK Manager**, cài Android SDK, Android SDK Platform-Tools, Android SDK Command-line Tools và Android Emulator.

Kiểm tra môi trường và chấp nhận giấy phép Android SDK:

```powershell
flutter doctor
flutter doctor --android-licenses
```

## 2. Tải dự án và cài thư viện

```powershell
git clone https://github.com/nmluanGL/flutter-labs-23it-b125.git
cd flutter-labs-23it-b125/flutter_app
flutter pub get
```

Với bản đã có trên máy tại ổ D:

```powershell
cd D:\FlutterLabs\flutter_app
flutter pub get
```

## 3. Mở trong Android Studio

1. Chọn **File → Open**.
2. Mở thư mục `flutter_app` chứa tệp `pubspec.yaml`.
3. Đặt đường dẫn Flutter SDK trong **Settings → Languages & Frameworks → Flutter** nếu IDE chưa nhận SDK. Trên máy hiện tại: `D:\flutter`.
4. Đợi IDE tải thư viện và hoàn tất đồng bộ Gradle. Lần đầu cần kết nối Internet.

## 4. Chọn thiết bị Android

**Dùng máy ảo:** mở **Device Manager**, tạo hoặc chọn thiết bị Android rồi nhấn nút khởi động. Máy cần hỗ trợ và bật tăng tốc máy ảo.

**Dùng điện thoại:** bật **Developer options → USB debugging**, kết nối USB và cho phép kết nối gỡ lỗi trên điện thoại.

Kiểm tra thiết bị đã kết nối:

```powershell
flutter devices
```

## 5. Chạy ứng dụng

Trong Android Studio, chọn thiết bị, mở `lib/main.dart` và nhấn **Run**.

Hoặc chạy từ terminal tại thư mục `flutter_app`:

```powershell
flutter run
```

Nếu có nhiều thiết bị, chọn mã thiết bị từ kết quả `flutter devices`:

```powershell
flutter run -d <device-id>
```

Khi ứng dụng mở, chọn bài lab trong danh sách để sử dụng. Lab Clima cần kết nối Internet để lấy thời tiết.

## 6. Tạo tệp APK

```powershell
flutter build apk --debug
```

Tệp cài đặt được tạo tại:

```text
flutter_app/build/app/outputs/flutter-apk/app-debug.apk
```
