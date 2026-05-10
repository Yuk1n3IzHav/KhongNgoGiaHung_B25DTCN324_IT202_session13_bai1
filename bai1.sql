USE RikkeiClinicDB;
-- PHẦN A: PHÂN TÍCH LỖI
-- 1. Câu lệnh UPDATE gây lỗi:
-- UPDATE Appointments
-- SET appointment_date = '2026-06-07 08:30:00'
-- WHERE appointment_id = 104;
-- 2. Giải thích:
-- - OLD.appointment_date: ngày khám cũ trước khi cập nhật
-- - NEW.appointment_date: ngày khám mới sau khi cập nhật
-- 3. Nguyên nhân lỗi:
-- Trigger cũ dùng OLD.appointment_date để kiểm tra nên sai logic.
-- Trong UPDATE cần kiểm tra NEW.appointment_date vì đây là giá trị mới người dùng nhập vào.

-- PHẦN B: SỬA TRIGGER 


DELIMITER //

CREATE TRIGGER PreventPastAppointments
BEFORE UPDATE ON Appointments
FOR EACH ROW
BEGIN

    IF NEW.appointment_date < NOW() THEN

        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Không thể đặt lịch khám!';

    END IF;

END //

DELIMITER ;