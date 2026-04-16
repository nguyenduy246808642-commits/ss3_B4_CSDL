-- Phương pháp 1: sao lưu dữ liệu sau đó xóa
-- 	Ưu:giải pgongs dung lượng và tốc độ truy vấn sẽ cao hơn
--     Nhược: Phức tạp, vẫn có rủi ro mất dữ liệu
-- Phương pháp 2: xóa mềm (soft delete) như đề bài yêu cầu
-- 	Ưu: An toàn khi xóa, không sơj mất, dễ kiểm toán
--     Nhược: Dung lượng không được giair phóng
--     
-- =>Giải pháp 2 sẽ phù hợp hơn

-- Sửa code 
-- đánh dấu đơn hủy
update orders
set isDeleted = 1
where status = 'canceled';

-- khi truy xuất bình thường
select OrderID, CustomerName, OrderDate, TotalAmount
from orders
where status = 'completed';

-- Khi cần kiểm toán 
select * from orders
where status = 'canceled';

