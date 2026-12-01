# 9 bài lab Flutter

## Cài đặt

Cài Flutter SDK 3.47.6 (Dart 3.13.5), Android Studio, Flutter plugin và Android SDK. Tạo máy ảo Android hoặc kết nối điện thoại đã bật USB debugging.

## Danh sách dự án

Mỗi thư mục là một ứng dụng Flutter độc lập, có `pubspec.yaml`, `lib/main.dart` và thư mục `android` riêng.

| Lab | Ứng dụng | Thư mục |
| --- | --- | --- |
| 1 | I Am Rich | [lab1_iamrich](lab1_iamrich) |
| 2 | MiCard | [lab2_micard](lab2_micard) |
| 3 | Dice | [lab3_diceapp](lab3_diceapp) |
| 4 | Magic 8 Ball | [lab4_magic8ballapp](lab4_magic8ballapp) |
| 5 | Xylophone | [lab5_xylophone](lab5_xylophone) |
| 6 | Quizzler | [lab6_quizzler](lab6_quizzler) |
| 7 | Destini | [lab7_destini](lab7_destini) |
| 8 | BMI Calculator | [lab8_bmi_calculator](lab8_bmi_calculator) |
| 9 | Clima | [lab9_clima](lab9_clima) |

## Chạy bằng Android Studio

1. Chọn **File > Open** và mở thư mục lab muốn chạy, ví dụ `lab3_diceapp`.
2. Chạy `flutter pub get` tại thư mục lab đó.
3. Mở `lib/main.dart`, chọn máy ảo hoặc điện thoại Android và bấm **Run**.
4. Khi chuyển bài, mở thư mục của lab tiếp theo.

## Chạy bằng terminal

```sh
cd lab3_diceapp
flutter pub get
flutter run
```

## Kiểm tra và tạo APK

Chạy trong thư mục của từng lab:

```sh
flutter analyze
flutter build apk --debug
```

File APK nằm tại `build/app/outputs/flutter-apk/app-debug.apk` của lab tương ứng. Lab 9 Clima cần kết nối Internet để tải dữ liệu thời tiết.
