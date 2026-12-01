# 9 bài thực hành Flutter — Nguyen Mai Luan

- Sinh viên: Nguyen Mai Luan
- MSSV: 23IT.B125
- GitHub: https://github.com/nmluanGL
- Dự án chạy bằng Android Studio: `D:\FlutterLabs\flutter_app`

Đây là bản triển khai Flutter/Dart cho 9 chủ đề lab trong yêu cầu môn học. Kho `LQT23072005/DNT` ban đầu dùng React Native/Expo. Bản Flutter nằm trong `flutter_app/`; mã Expo và lịch sử Git gốc được giữ để minh bạch nguồn tham khảo. Không cần chạy npm/Expo để sử dụng bản Flutter.

## Mở và chạy

1. Android Studio → File → Open → chọn `D:\FlutterLabs\flutter_app` (thư mục có `pubspec.yaml`).
2. Kiểm tra plugin Flutter và Dart, SDK Flutter tại `D:\flutter`.
3. Chạy `flutter pub get` trong thư mục `flutter_app`.
4. Mở Device Manager, khởi động một máy ảo Android hoặc kết nối điện thoại có USB debugging.
5. Chọn thiết bị, mở `lib/main.dart`, nhấn Run.

Lệnh tương đương:

```powershell
cd D:\FlutterLabs\flutter_app
flutter pub get
flutter analyze
flutter test
flutter run
```

SDK Android trên máy: `D:\AndroidDev\Sdk`. Bộ nhớ đệm Pub và Gradle sử dụng `D:\AndroidDev\pub-cache` và `D:\AndroidDev\gradle`.

## Các bài lab

| Lab | Ứng dụng | Nội dung và cách trình diễn |
|---|---|---|
| 1 | I Am Rich | Bố cục, Icon, Text; mở màn hình có kim cương và thông điệp. |
| 2 | MiCard | Danh thiếp với tên, MSSV, GitHub; sử dụng CircleAvatar, Card, ListTile. |
| 3 | Dice | Bấm gieo xúc xắc; hai mặt đổi ngẫu nhiên 1–6, cập nhật tổng và số lần gieo. |
| 4 | Magic 8 Ball | Đặt câu hỏi rồi chạm quả cầu hoặc bấm nút; câu trả lời được chọn ngẫu nhiên. |
| 5 | Xylophone | Bấm 7 phím để phát Đồ–Si; dùng gói just_audio và 7 tệp WAV đóng gói sẵn. |
| 6 | Quizzler | Trả lời đúng/sai, theo dõi tiến trình và điểm; có màn hình kết quả, nút làm lại. Logic tách trong QuizBrain. |
| 7 | Destini | Truyện hư cấu khám phá khu rừng, rẽ nhánh theo lựa chọn và có 3 kết thúc; có chơi lại. Logic tách trong StoryBrain. |
| 8 | BMI Calculator | Điều chỉnh chiều cao/cân nặng, tính BMI và phân loại; công thức tách trong BmiCalculator. |
| 9 | Clima | Tìm thành phố để lấy thời tiết trực tiếp: nhiệt độ, cảm giác như, độ ẩm, gió và thời điểm dữ liệu. Có tải, thử lại, lỗi mạng và không tìm thấy địa danh. |

## Cấu trúc

- `flutter_app/lib/main.dart`: ứng dụng và menu 9 lab.
- `flutter_app/lib/labs/`: giao diện từng lab.
- `flutter_app/lib/models/`: logic và dịch vụ thời tiết.
- `flutter_app/assets/audio/`: 7 âm thanh tổng hợp cục bộ, không cần mạng.
- `flutter_app/test/`: kiểm tra logic, API giả lập và tương tác widget.
- `flutter_app/docs/BAO_CAO_LAB.md`: mô tả và kịch bản ghi hình.

## Nguồn tham khảo

- Kho của LQT23072005: https://github.com/LQT23072005/DNT (commit gốc `70e643e`).
- Flutter: https://docs.flutter.dev/
- just_audio: https://pub.dev/packages/just_audio
- Open-Meteo: https://open-meteo.com/ — dữ liệu thời tiết CC BY 4.0; địa danh từ GeoNames qua Geocoding API.
- Âm thanh WAV được tổng hợp bằng sóng sin và các họa âm cho bản Flutter này.

Thông tin nguồn và giấy phép MIT đi kèm kho gốc được giữ nguyên. Bản chuyển đổi có trợ giúp công cụ AI; sinh viên cần đọc, hiểu, kiểm tra và tuân thủ quy định sử dụng mã tham khảo của môn học.

## Phạm vi

Clima tìm thời tiết theo tên thành phố, không yêu cầu GPS hoặc API key. Bản này dùng một ứng dụng chứa 9 màn hình lab. Ảnh đề bài không nêu rõ phải nộp 9 dự án độc lập; nếu giảng viên yêu cầu độc lập cần tách dự án trước khi nộp.

Yêu cầu trong ảnh còn gồm video, ảnh chụp và mô tả, nộp mã nguồn theo link Google Drive do giảng viên cung cấp. Việc đẩy GitHub không thay thế bước nộp Google Drive.
