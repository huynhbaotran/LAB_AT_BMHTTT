# HỌC PHẦN: AN TOÀN VÀ BẢO MẬT THÔNG TIN

## LAB 3: MÃ HÓA KHÓA CÔNG KHAI
**RSA – ECC – Hệ mã lai RSA + AES – Chữ ký số ECDSA – SQL Server**

---

### Thông tin sinh viên
* **Họ và tên:** Huỳnh Bảo Trân
* **Lớp:** 11_ĐH_TMĐT
* **MSSV:** 1150070045
* **Link Youtube:** https://youtu.be/By9_c_KZcDI

---

### NỘI DUNG THỰC HÀNH

* **Bài 3.1 - RSA (Console):** Tạo cặp khóa RSA 2048/3072 bit; chạy mã hóa và giải mã `"HELLO RSA"`; ghi nhận thời gian tạo khóa, độ dài bản mã và giới hạn dữ liệu đầu vào.
* **Bài 3.2 - RSA (Swing):** Thiết kế form `frm_RSA`, tạo khóa và mã hóa/giải mã bằng RSA-OAEP; quan sát bản mã có thể khác nhau ở các lần mã hóa cùng một thông điệp.
* **Bài 3.3 - ECC:** Thiết kế form `frm_ECC`, tạo cặp khóa trên đường cong `secp256r1` (P-256), mã hóa theo cơ chế ECDH + HKDF + AES-GCM; lưu/nạp khóa và kiểm tra giải mã với khóa sai.
* **Bài 3.4 - Hệ mã lai RSA + AES:** Sử dụng AES-256-GCM mã hóa văn bản dài và RSA-OAEP mã hóa khóa AES; kiểm thử phát hiện bản mã bị thay đổi.
* **Bài 3.5 - Chữ ký số ECDSA:** Tạo chữ ký số, xác minh thông điệp, thử sửa thông điệp hoặc thay cặp khóa để quan sát kết quả `VALID`/`INVALID`.
* **Tích hợp hệ thống:** Tạo form `frm_Menu`, `frm_KetNoiSQL` và `frm_LichSu`; kết nối SQL Server, ghi/đọc bảng `dbo.History` và xem thống kê lịch sử trong SSMS.
