DROP DATABASE IF EXISTS rikkei_clinics_db;
CREATE DATABASE rikkei_clinics_db;
USE rikkei_clinics_db;

-- 1. Bảng Bệnh nhân (Patients)
-- 1. Bảng Bệnh nhân (Patients)
CREATE TABLE Patients (
    patient_id INT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    phone VARCHAR(15) UNIQUE NOT NULL,
    date_of_birth DATE
);

-- 2. Bảng Nhân sự / Bác sĩ (Employees)
CREATE TABLE Employees (
    employee_id INT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    position VARCHAR(50) NOT NULL,
    salary DECIMAL(18,2) NOT NULL
);

-- 3. Bảng Khoa (Departments)
CREATE TABLE Departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL
);

-- 4. Bảng Giường bệnh (Beds)
CREATE TABLE Beds (
    bed_id INT PRIMARY KEY,
    dept_id INT NOT NULL,
    patient_id INT DEFAULT NULL, -- NULL nghĩa là giường trống
    FOREIGN KEY (dept_id) REFERENCES Departments(dept_id),
    FOREIGN KEY (patient_id) REFERENCES Patients(patient_id)
);

-- 5. Bảng Lịch khám (Appointments)
CREATE TABLE Appointments (
    appointment_id INT PRIMARY KEY,
    patient_id INT NOT NULL,
    doctor_id INT NOT NULL,
    appointment_date DATETIME NOT NULL,
    status VARCHAR(20) NOT NULL DEFAULT 'Pending', -- 'Pending', 'Completed', 'Cancelled'
    FOREIGN KEY (patient_id) REFERENCES Patients(patient_id),
    FOREIGN KEY (doctor_id) REFERENCES Employees(employee_id)
);

-- 6. Bảng Kho Vật tư Y tế (Inventory)
CREATE TABLE Inventory (
    item_id INT PRIMARY KEY,
    item_name VARCHAR(100) NOT NULL,
    stock_quantity INT NOT NULL DEFAULT 0
);

-- 7. Bảng Kho Thuốc (Medicines)
CREATE TABLE Medicines (
    medicine_id INT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    price DECIMAL(18,2) NOT NULL,
    stock INT NOT NULL DEFAULT 0
);

-- 8. Bảng Công nợ Bệnh nhân (Patient_Invoices)
CREATE TABLE Patient_Invoices (
    patient_id INT PRIMARY KEY,
    total_due DECIMAL(18,2) NOT NULL DEFAULT 0,
    last_updated DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (patient_id) REFERENCES Patients(patient_id)
);

-- 9. Bảng Sản phẩm (Products)
CREATE TABLE Products (
    product_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(150) NOT NULL,
    price DECIMAL(18,2) NOT NULL,
    stock INT NOT NULL DEFAULT 0
);

-- 10. Bảng Dịch vụ khám (Services) 
CREATE TABLE Services (
    service_id INT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    price DECIMAL(18,2) NOT NULL
);

-- 11. Bảng Ví điện tử (Wallets) 
CREATE TABLE Wallets (
    patient_id INT PRIMARY KEY,
    balance DECIMAL(18,2) NOT NULL DEFAULT 0,
    status VARCHAR(20) NOT NULL DEFAULT 'Active', -- 'Active', 'Inactive'
    FOREIGN KEY (patient_id) REFERENCES Patients(patient_id)
);

-- 12. Bảng Lịch sử sử dụng dịch vụ (Service_Usages) 
CREATE TABLE Service_Usages (
    usage_id INT AUTO_INCREMENT PRIMARY KEY,
    patient_id INT NOT NULL,
    service_id INT NOT NULL,
    actual_price DECIMAL(18,2) DEFAULT 0,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (patient_id) REFERENCES Patients(patient_id),
    FOREIGN KEY (service_id) REFERENCES Services(service_id)
);

-- PHẦN 2: CHÈN DỮ LIỆU MẪU (TEST CASES)
-- Chèn Bệnh nhân
INSERT INTO Patients (patient_id, full_name, phone, date_of_birth) VALUES
(1, 'Nguyen Van An', '0901111222', '1990-05-15'),
(2, 'Tran Thi Binh', '0912222333', '1985-08-20'),
(3, 'Le Hoang Cuong', '0923333444', '2000-12-01');

-- Chèn Nhân sự 
INSERT INTO Employees (employee_id, full_name, position, salary) VALUES
(101, 'Dr. Hoang Minh', 'Doctor', 20000.00),
(102, 'Dr. Lan Anh', 'Doctor', 25000.00),
(103, 'Nurse Thu Ha', 'Nurse', 12000.00);

-- Chèn Khoa
INSERT INTO Departments (dept_id, dept_name) VALUES
(1, 'Khoa Ngoai'),
(2, 'Khoa Noi'),
(3, 'Khoa ICU');

-- Chèn Giường bệnh
INSERT INTO Beds (bed_id, dept_id, patient_id) VALUES
(101, 1, 1),    -- Bệnh nhân 1 đang nằm giường 101 Khoa Ngoại
(201, 2, NULL), -- Giường 201 Khoa Nội đang trống
(301, 3, 2);    -- Bệnh nhân 2 đang nằm ICU

-- Chèn Lịch khám 
INSERT INTO Appointments (appointment_id, patient_id, doctor_id, appointment_date, status) VALUES
(104, 1, 101, '2026-06-10 08:30:00', 'Pending'),
(105, 2, 102, '2026-05-01 09:00:00', 'Completed'),
(106, 3, 101, '2026-05-02 10:00:00', 'Cancelled');

-- Chèn Vật tư 
INSERT INTO Inventory (item_id, item_name, stock_quantity) VALUES
(10, 'Khau trang y te N95', 1000),
(11, 'Gang tay vo trung', 500),
(12, 'Dung dich sat khuan', 200);

-- Chèn Thuốc
INSERT INTO Medicines (medicine_id, name, price, stock) VALUES
(1, 'Amoxicillin 500mg', 15000, 100),  -- Tồn kho nhiều
(2, 'Panadol Extra', 5000, 5);         -- Tồn kho ít

-- Chèn Công nợ Bệnh nhân
INSERT INTO Patient_Invoices (patient_id, total_due) VALUES
(1, 1500000.00), -- Đã sửa: Nợ 1.5tr để test bài Giải phóng giường bệnh
(2, 0),
(3, 0);

-- Chèn Sản phẩm E-commerce 
INSERT INTO Products (name, price, stock) VALUES
('May do huyet ap Omron', 850000.00, 20),
('May do duong huyet', 450000.00, 15);

-- Chèn Dịch vụ
INSERT INTO Services (service_id, name, price) VALUES
(1, 'Sieu am o bung', 200000.00),
(2, 'Xet nghiem mau', 150000.00),
(3, 'Chup X-Quang', 250000.00);

-- Chèn Ví điện tử
INSERT INTO Wallets (patient_id, balance, status) VALUES
(1, 500000.00, 'Active'),    -- Test Case 1: Đủ tiền thanh toán
(2, 50000.00, 'Active'),     -- Test Case 3: Cháy ví (Chỉ có 50k, không đủ khám 200k)
(3, 1000000.00, 'Inactive'); -- Test Case 2: Nhiều tiền nhưng thẻ bị khóa



DELIMITER //

CREATE PROCEDURE Secondary_procedure (
    s_patient_id INT,
    s_dept_id INT,
    OUT id_empty_room INT
)
BEGIN
    DECLARE stt VARCHAR(20);
    DECLARE dept VARCHAR(100);
    -- Lấy trạng thái hồ sơ
    SELECT status INTO stt
    FROM Appointments
    WHERE patient_id = s_patient_id
    LIMIT 1;
    -- Nếu đã xuất viện
    IF stt = 'Completed' THEN
        SET id_empty_room = NULL;
        SELECT 'Bệnh nhân đã xuất viện' AS Announcement;
    ELSE
        -- kiểm tra khoa tồn tại
        IF NOT EXISTS (
            SELECT 1 FROM Departments WHERE dept_id = s_dept_id
        ) THEN
            SET id_empty_room = NULL;
            SELECT 'Error: Department does not exist' AS Announcement;
        ELSE
            -- Lấy tên khoa
            SELECT dept_name INTO dept
            FROM Departments
            WHERE dept_id = s_dept_id;
            -- Kiểm tra giường
            IF NOT EXISTS (
                SELECT 1
                FROM Beds
                WHERE dept_id = s_dept_id
                AND patient_id IS NULL
            ) THEN
                SET id_empty_room = NULL;
                SELECT CONCAT('Từ chối: ', dept, ' đã hết giường') AS Announcement;
            ELSE
                -- Lấy giường trống
                SELECT bed_id INTO id_empty_room
                FROM Beds
                WHERE dept_id = s_dept_id
                AND patient_id IS NULL
                LIMIT 1;
                SELECT id_empty_room AS Announcement;
            END IF;
        END IF;
    END IF;
END //

DELIMITER ;

CALL Secondary_procedure(1, 2, @id_empty_room);


DELIMITER //

CREATE PROCEDURE Master_transfer_patient (
    p_patient_id INT,
    p_target_dept_id INT
)
BEGIN
    DECLARE v_empty_bed INT;
    DECLARE v_current_bed INT;

    START TRANSACTION;

    -- 1. Gọi procedure phụ
    CALL Secondary_procedure(p_patient_id, p_target_dept_id, v_empty_bed);

    -- 2. không có giường -> dừng  (KHÔNG giải phóng )
    IF v_empty_bed IS NULL THEN
        ROLLBACK;
    ELSE
        -- 3. Lấy giường hiện tại của bệnh nhân
        SELECT bed_id INTO v_current_bed
        FROM Beds
        WHERE patient_id = p_patient_id
        LIMIT 1;
        -- 4. Gán giường mới
        UPDATE Beds
        SET patient_id = p_patient_id
        WHERE bed_id = v_empty_bed;
        -- 5. Giải phóng giường cũ
        UPDATE Beds
        SET patient_id = NULL
        WHERE bed_id = v_current_bed;
        COMMIT;
        SELECT CONCAT('Success: Patient moved to bed ', v_empty_bed) AS Message;
    END IF;
END //
DELIMITER ;

CALL Master_transfer_patient(1, 2);
CALL Master_transfer_patient(1, 3);
CALL Master_transfer_patient(2, 2);
CALL Master_transfer_patient(1, 999);

-- [Start]
--    |
-- Nhận yêu cầu chuyển khoa (patient_id, dept_id)
--    |
-- CHECK 1: Dept có tồn tại?
--    |- NO -> "Error: Department does not exist" -> END
--    |- YES 
--        |
-- 	CHECK 2: Trạng thái bệnh nhân = Completed?
-- 	   |- YES -> "Patient already discharged" -> END
-- 	   |- NO 
-- 		  |
-- 	Gọi Secondary_procedure (tìm giường)
-- 	   |
-- 	CHECK 3: Có giường trống?
-- 	   |- NO -> "Từ chối: Khoa X đã hết giường" -> END (KHÔNG giải phóng giường cũ)
-- 	   |- YES 
-- 		   |
-- 		BEGIN TRANSACTION
-- 		   |
-- 		Lấy giường hiện tại
-- 		   |
-- 		Gán bệnh nhân vào giường mới
-- 		   |
-- 		Giải phóng giường cũ
-- 		   |
-- 		COMMIT
-- 		   |
-- 		"Success"
-- 		   |
-- 		[End]