

-- 1. xóa bỏ trigger cũ có logic sai lệch
drop trigger if exists preventpastappointments;

-- 2. thiết lập lại delimiter để viết khối lệnh trigger
delimiter //

/*
   trigger: preventpastappointments
   mục tiêu: chặn mọi hành vi dời lịch khám về thời điểm nhỏ hơn thời gian hiện tại.
   logic sửa đổi: sử dụng từ khóa 'new' để kiểm tra dữ liệu đầu vào.
*/
create trigger preventpastappointments
before update on appointments
for each row
begin
    -- thay đổi từ old thành new để kiểm tra giá trị đang được cập nhật
    if new.appointment_date < now() then
        signal sqlstate '45000' 
        set message_text = 'lỗi: không thể dời lịch khám về một thời điểm trong quá khứ!';
    end if;
end //

delimiter ;

-- thông báo: hoàn tất quá trình vá lỗ hổng dữ liệu.