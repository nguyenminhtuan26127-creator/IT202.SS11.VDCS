CREATE DATABASE ss11_bt3;
USE ss11_bt3;

DELIMITER //

CREATE PROCEDURE CalculateHospitalFee(
    IN p_total_cost DECIMAL(10,2),
    IN p_patient_type VARCHAR(20),
    OUT p_final_amount DECIMAL(10,2),
    OUT p_message VARCHAR(100)
)
BEGIN
	If p_total_cost < 0 THEN 
		SET p_final_amount = 0;
		SET p_message = "Lỗi: Chi phí không hợp lệ";
	ELSE 
		IF p_patient_type = 'BHYT' THEN SET p_final_amount = p_total_cost * 0.2;
        ELSEIF p_patient_type = 'VIP' THEN SET p_final_amount = p_total_cost * 0.9;
        ELSEIF p_patient_type = 'THUONG' THEN SET p_final_amount = p_total_cost ;
        ELSE 
			SET p_final_amount = 0;
			SET p_message = 'Lỗi: Diện bệnh nhân không hợp lệ';
        END IF;
        IF p_patient_type IN ('BHYT', 'VIP', 'THUONG') THEN
            SET p_message = 'Đã tính toán xong';
		END IF;
	END IF;
END //
DELIMITER ;

-- kiểm thử th BHYT 
CALL CalculateHospitalFee(
    1000000,
    'BHYT',
    @final_amount,
    @message
);

SELECT @final_amount, @message;

-- kiểm thử trường hợp VIP 
CALL CalculateHospitalFee(
    1000000,
    'VIP',
    @final_amount,
    @message
);

SELECT @final_amount, @message;

-- kiểm thử trường hợp THUONG
CALL CalculateHospitalFee(
    1000000,
    'THUONG',
    @final_amount,
    @message
);

SELECT @final_amount, @message;

-- kiểm thử trường hợp chi phí âm 
CALL CalculateHospitalFee(
    -500000,
    'VIP',
    @final_amount,
    @message
);

SELECT @final_amount, @message;