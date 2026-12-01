# Mô tả 9 bài lab

Nguyen Mai Luan — MSSV 23IT.B125

Ứng dụng gồm menu dẫn đến 9 màn hình Flutter/Dart. Nhấn mũi tên quay lại để trở về danh sách.

## Lab 1 — I Am Rich
Mục tiêu: tạo ứng dụng Flutter từ đầu, sử dụng MaterialApp, Scaffold, Column, Icon và Text. Màn hình hiển thị kim cương, thông điệp và thông tin sinh viên.

## Lab 2 — MiCard
Mục tiêu: xây dựng giao diện danh thiếp với CircleAvatar, Card, ListTile, khoảng cách và màu sắc. Danh thiếp hiển thị tên Nguyen Mai Luan, MSSV 23IT.B125 và GitHub nmluanGL.

## Lab 3 — Dice
Mục tiêu: quản lý trạng thái bằng StatefulWidget và setState. Mỗi lần bấm tạo hai số ngẫu nhiên trong khoảng 1–6; giao diện cập nhật hai mặt xúc xắc, tổng và số lượt gieo.

## Lab 4 — Magic 8 Ball
Mục tiêu: vận dụng trạng thái và danh sách dữ liệu. Người dùng đặt câu hỏi rồi chạm quả cầu; ứng dụng chọn câu trả lời ngẫu nhiên. Nội dung chỉ phục vụ trò chơi.

## Lab 5 — Xylophone
Mục tiêu: tích hợp package Flutter và tài nguyên âm thanh. Gói just_audio phát 7 nốt nhạc từ tệp WAV cục bộ; các player được nạp trước và giải phóng khi rời màn hình.

## Lab 6 — Quizzler
Mục tiêu: mô đun hóa mã. Question lưu câu hỏi/đáp án; QuizBrain quản lý tiến trình, kết quả và điểm; giao diện chỉ hiển thị và nhận lựa chọn. Sau 6 câu, ứng dụng hiển thị tổng điểm và cho làm lại.

## Lab 7 — Destini
Mục tiêu: xây dựng câu chuyện phân nhánh. StoryNode mô tả nút truyện và các lựa chọn; StoryBrain chuyển nút theo quyết định. Câu chuyện hư cấu có 3 kết thúc và chức năng chơi lại.

## Lab 8 — BMI Calculator
Mục tiêu: tạo giao diện tương tác với Slider, Card và màn hình kết quả. Công thức BMI = cân nặng (kg) / bình phương chiều cao (m). Bài minh họa phân loại cho người trưởng thành; kết quả tham khảo, không phải chẩn đoán.

## Lab 9 — Clima
Mục tiêu: xử lý Future/async/await, HTTP, JSON và trạng thái mạng. WeatherService tìm tọa độ qua Open-Meteo Geocoding, sau đó lấy thời tiết theo tọa độ. UI hiển thị nhiệt độ, cảm giác như, độ ẩm, gió, mô tả và thời điểm dữ liệu. Tìm theo tên thành phố; không tích hợp GPS. Khi không có thành phố hoặc mất mạng, màn hình báo lỗi và cho thử lại.

## Kịch bản ghi video và ảnh chụp

1. Mở menu có tên và MSSV, giới thiệu dự án Flutter.
2. Mở lần lượt lab 1, 2 và chụp giao diện.
3. Lab 3: gieo ít nhất 3 lần để thấy trạng thái thay đổi.
4. Lab 4: lắc quả cầu vài lần, chụp một câu trả lời.
5. Lab 5: bấm lần lượt 7 phím, ghi cả âm thanh thiết bị.
6. Lab 6: trả lời đủ 6 câu, chụp kết quả và bấm làm lại.
7. Lab 7: đi một nhánh tới kết thúc, chơi lại để xem nhánh khác.
8. Lab 8: đổi thanh trượt, bấm tính, chụp kết quả.
9. Lab 9: tìm Da Nang, London; thử tên vô nghĩa để trình diễn báo lỗi.
10. Kết thúc bằng mã nguồn và tài liệu mô tả. Đóng gói source, ảnh, video rồi nộp theo link Drive của thầy.

Nguồn tham khảo: https://github.com/LQT23072005/DNT. Bản gốc là Expo; bản này triển khai lại bằng Flutter/Dart với trợ giúp AI. Nguồn dữ liệu thời tiết: Open-Meteo (CC BY 4.0), địa danh GeoNames.
