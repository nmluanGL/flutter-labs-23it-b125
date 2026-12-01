# Lab 8 BMI Calculator

## Cài đặt

1. Cài Flutter SDK 3.47.6 hoặc bản tương thích Dart 3.13.5.
2. Cài Android Studio, Flutter plugin và Android SDK.
3. Mở thư mục `lab8_bmi_calculator` trong Android Studio.
4. Chạy lệnh sau tại thư mục dự án:

```sh
flutter pub get
```

## Chạy ứng dụng

Khởi động máy ảo Android hoặc kết nối điện thoại đã bật USB debugging. Chọn thiết bị, mở `lib/main.dart` rồi bấm Run.

Hoặc chạy từ terminal:

```sh
flutter run
```

## Kiểm tra và tạo APK

```sh
flutter analyze
flutter build apk --debug
```

APK được tạo tại `build/app/outputs/flutter-apk/app-debug.apk`.
