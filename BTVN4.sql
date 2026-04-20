/*
BTVN4:
	So với việc dùng nhiều điều kiện OR lặp lại, sử dụng mệnh đề IN giúp mã nguồn ngắn gọn và chuyên nghiệp hơn. 
	Về mặt quản trị, IN cực kỳ dễ mở rộng khi chỉ cần thêm giá trị vào danh sách mà không làm rối câu lệnh. 
	Đặc biệt, hiệu năng của IN thường tốt hơn do các bộ máy SQL tối ưu hóa việc tìm kiếm trong một tập hợp (set) 
    nhanh hơn so với việc quét từng điều kiện OR riêng lẻ.
    
    Nếu hệ thống gửi xuống một mảng rỗng, câu lệnh SQL dùng IN () sẽ bị lỗi vì trong ngoặc không có giá trị. 
    Để chặn lỗi này ở Backend, em sẽ:
	Kiểm tra độ dài mảng: Nếu reasons.length === 0, không gọi Database mà trả về mảng rỗng ngay lập tức 
    (vì không có nguyên nhân nào thì chắc chắn không có đơn hàng nào thỏa mãn).
    if (!reasons || reasons.length === 0) {
    return []; 
	}
 */
 
SELECT *
FROM Orders
WHERE status = 'FAILED'
  AND reason IN ('KHACH_HUY', 'QUAN_DONG_CUA', 'KHONG_CO_TAI_XE', 'BOM_HANG');