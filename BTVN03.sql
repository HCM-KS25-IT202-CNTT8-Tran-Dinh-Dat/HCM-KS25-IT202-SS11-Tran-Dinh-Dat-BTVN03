


-- 1. Xác định dữ liệu đầu vào và đầu ra

-- Procedure cần nhận loại bệnh nhân và tổng chi phí khám bệnh để thực hiện tính toán, 
-- nên hai dữ liệu này phù hợp dùng tham số IN. Sau khi tính xong, hệ thống cần trả về số tiền phải thanh toán và thông báo kết quả, 
-- nên hai dữ liệu này phù hợp dùng tham số OUT.
-- 2. Giải pháp và các bước thực hiện
-- Hệ thống cần kiểm tra tổng chi phí trước khi tính toán. Nếu chi phí là số âm thì không được xử lý, phải trả về số tiền bằng 0 và 
-- thông báo lỗi. Nếu dữ liệu hợp lệ, hệ thống sẽ dùng cấu trúc IF...ELSEIF...ELSE để tính tiền theo từng diện bệnh nhân: BHYT trả 20%, 
-- VIP giảm 10%, còn THUONG trả toàn bộ chi phí.

DELIMITER //

CREATE PROCEDURE CalculatePayment(
    IN p_patient_type VARCHAR(20),
    IN p_total_cost DECIMAL(18,2),
    OUT p_final_amount DECIMAL(18,2),
    OUT p_message VARCHAR(100)
)
BEGIN

    IF p_total_cost < 0 THEN
        SET p_final_amount = 0;
        SET p_message = 'Lỗi: Chi phí không hợp lệ';
    ELSE

        IF p_patient_type = 'BHYT' THEN
            SET p_final_amount = p_total_cost * 0.2;

        ELSEIF p_patient_type = 'VIP' THEN
            SET p_final_amount = p_total_cost * 0.9;

        ELSE
            SET p_final_amount = p_total_cost;

        END IF;

        SET p_message = 'Đã tính toán xong';

    END IF;

END //

DELIMITER ;

CALL CalculatePayment('BHYT', 1000000, @amount, @msg);
SELECT @amount, @msg;

CALL CalculatePayment('VIP', 1000000, @amount, @msg);
SELECT @amount, @msg;

CALL CalculatePayment('THUONG', 1000000, @amount, @msg);
SELECT @amount, @msg;

CALL CalculatePayment('VIP', -500000, @amount, @msg);
SELECT @amount, @msg;