use ss14;
delimiter $$
create procedure transferBed(
in p_patient_id int,
in p_new_bed_id int
)
begin
update beds 
set  patient_id = null
where patient_id = p_patient_id;
update beds
set patient_id = p_patient_id
where bed_id = p_new_bed_id;
end$$

delimiter ;
-- Vì transaction phải đảm bảo “hoặc thực hiện toàn bộ, hoặc không thực hiện gì cả”, không được ở trạng thái dang dở.\
drop procedure transferBed;
delimiter //
create procedure transferBed(
in p_patient_id int,
in p_new_bed_id int
)
begin
	declare price int;
    
    start transaction;
	if price = 1 then
    update beds 
	set  patient_id = null
	where patient_id = p_patient_id;
	update beds
	set patient_id = p_patient_id
	where bed_id = p_new_bed_id;
    commit;
    else
    rollback;
    end if;
    SELECT 'Giuong da co nguoi nam hoac khong ton tai!' AS message;
end //
delimiter ;