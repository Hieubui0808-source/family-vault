FAMILY VAULT V1.0
1. Tạo repository GitHub mới, ví dụ family-vault. Upload 5 file index.html, app.js, manifest.json, sw.js, icon.png vào thư mục gốc. Không upload bản sao lưu hoặc tài liệu cá nhân.
2. Settings > Pages > Deploy from a branch > main > / (root) > Save. Mở URL HTTPS được GitHub cấp bằng Safari.
3. Chia sẻ > Thêm vào màn hình chính. Mở ứng dụng từ biểu tượng, tạo mật khẩu dài tối thiểu 12 ký tự. Cài đặt > nhập tên và ngày sinh của 4 thành viên. Không nhập thông tin cá nhân vào GitHub.
4. Thêm hồ sơ, chọn thành viên, danh mục, ảnh hoặc file. Các tệp được xuất qua nút đính kèm để xem trong Tệp. Chi phí nhập VNĐ. Ngày hết hạn hiển thị khi mở trang chủ.
5. Cài đặt > Xuất bản sao lưu mã hóa > lưu vào Tệp/iCloud Drive. Kiểm tra bản sao lưu trên một trình duyệt/kho mới trước khi dựa vào nó. Khôi phục chỉ hỗ trợ kho chưa được tạo; không xóa kho hiện có trước khi kiểm tra bản sao lưu. Mất mật khẩu không thể khôi phục.
6. Sau lần tải đầu tiên, kiểm tra chế độ máy bay. Safari và PWA có thể dùng vùng lưu trữ khác nhau. Không xóa dữ liệu web. Không dùng làm bản duy nhất của giấy tờ quan trọng.
Giới hạn: bản này chưa tích hợp OCR, Face ID, thông báo nền, xem file trực tiếp trong app, biểu đồ tăng trưởng, danh mục tùy chỉnh hoặc thay mật khẩu. Mỗi lần thêm tệp tối đa 15 MB; toàn bộ kho được mã hóa lại mỗi lần lưu nên không phù hợp kho lớn. Mã hóa AES-GCM 256 bit, PBKDF2 SHA-256 600000 vòng, salt 16 byte, IV ngẫu nhiên 12 byte. Không có kiểm toán bảo mật độc lập. Mã nguồn hosting có thể bị thay đổi nếu tài khoản GitHub bị xâm nhập; bật 2FA. Không gửi tài liệu lên máy chủ từ mã ứng dụng này.

V1.1 – Quét đơn thuốc
Giữ nguyên database và mật khẩu V1.0 nếu dùng cùng địa chỉ website. Sao lưu trước khi cập nhật.
Để OCR tự động: upload toàn bộ file, bao gồm .github/workflows/pages.yml (tạo file theo đúng đường dẫn nếu iPhone không hiển thị thư mục ẩn). Settings > Pages > Source: GitHub Actions. Chạy workflow Build Family Vault with local OCR. Workflow tải thư viện và mô hình OCR tiếng Việt/Anh vào site; không gửi ảnh đơn thuốc đi. Cần Internet lần đầu để cài cache. Chưa kiểm thử workflow trên GitHub hay OCR trên iPhone. Nếu chưa có bộ OCR, dùng Live Text trong ứng dụng Ảnh iPhone, sao chép chữ và dán vào ô văn bản. Phân tích theo mẫu đơn in, có thể thiếu trường hoặc sai; luôn đối chiếu đơn gốc. Không tự suy diễn liều dùng.

V1.2: Thư mục 2 cột theo thành viên. Sao lưu trước khi cập nhật; giữ nguyên URL và IndexedDB.
