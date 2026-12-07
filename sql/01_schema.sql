CREATE DATABASE IF NOT EXISTS outpatient DEFAULT CHARACTER SET utf8mb4;
USE outpatient;

DROP TABLE IF EXISTS prescription;
DROP TABLE IF EXISTS registration;
DROP TABLE IF EXISTS patient;
DROP TABLE IF EXISTS doctor;
DROP TABLE IF EXISTS department;

CREATE TABLE department (
  id    INT          NOT NULL AUTO_INCREMENT,
  name  VARCHAR(32)  NOT NULL,
  floor INT          NOT NULL DEFAULT 1,
  PRIMARY KEY (id),
  UNIQUE KEY uk_dept_name (name)
) COMMENT '科室';

CREATE TABLE doctor (
  id       INT          NOT NULL AUTO_INCREMENT,
  name     VARCHAR(32)  NOT NULL,
  dept_id  INT          NOT NULL,
  title    VARCHAR(16)  NOT NULL COMMENT '职称',
  PRIMARY KEY (id),
  KEY idx_dept (dept_id),
  CONSTRAINT fk_doctor_dept FOREIGN KEY (dept_id) REFERENCES department (id)
) COMMENT '医生';

CREATE TABLE patient (
  id        INT          NOT NULL AUTO_INCREMENT,
  name      VARCHAR(32)  NOT NULL,
  gender    CHAR(1)      NOT NULL COMMENT 'M/F',
  birth     DATE         NOT NULL,
  phone     VARCHAR(11),
  PRIMARY KEY (id)
) COMMENT '患者';

CREATE TABLE registration (
  id          BIGINT      NOT NULL AUTO_INCREMENT,
  patient_id  INT         NOT NULL,
  doctor_id   INT         NOT NULL,
  visit_time  DATETIME    NOT NULL,
  fee         DECIMAL(8,2) NOT NULL DEFAULT 0.00,
  PRIMARY KEY (id),
  KEY idx_patient (patient_id),
  KEY idx_doctor_time (doctor_id, visit_time),
  CONSTRAINT fk_reg_patient FOREIGN KEY (patient_id) REFERENCES patient (id),
  CONSTRAINT fk_reg_doctor  FOREIGN KEY (doctor_id)  REFERENCES doctor (id)
) COMMENT '挂号';

CREATE TABLE prescription (
  id          BIGINT       NOT NULL AUTO_INCREMENT,
  reg_id      BIGINT       NOT NULL,
  drug        VARCHAR(64)  NOT NULL,
  dosage      VARCHAR(32)  NOT NULL,
  amount      DECIMAL(8,2) NOT NULL DEFAULT 0.00,
  PRIMARY KEY (id),
  KEY idx_reg (reg_id),
  CONSTRAINT fk_rx_reg FOREIGN KEY (reg_id) REFERENCES registration (id)
) COMMENT '处方明细';

INSERT INTO department (name, floor) VALUES ('内科', 2), ('外科', 3), ('儿科', 1);
INSERT INTO doctor (name, dept_id, title) VALUES ('王医生', 1, '主任医师'), ('李医生', 2, '主治医师');
INSERT INTO patient (name, gender, birth, phone) VALUES
  ('张三', 'M', '1990-05-01', '13800000001'),
  ('李四', 'F', '1988-11-23', '13800000002');
INSERT INTO registration (patient_id, doctor_id, visit_time, fee) VALUES
  (1, 1, '2026-12-01 09:30:00', 20.00),
  (2, 2, '2026-12-01 10:10:00', 20.00);
INSERT INTO prescription (reg_id, drug, dosage, amount) VALUES
  (1, '阿莫西林', '0.5g tid', 36.50),
  (2, '布洛芬', '0.3g bid', 18.00);
