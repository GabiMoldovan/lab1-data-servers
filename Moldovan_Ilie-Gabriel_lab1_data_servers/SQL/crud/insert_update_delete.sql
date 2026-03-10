-- BEGIN::Valid patients with unique phone numbers and birth dates in the past --

INSERT INTO patients VALUES (1,'John','Doe',DATE '1990-05-10','0710000001');
INSERT INTO patients VALUES (2,'Alice','Smith',DATE '1985-09-21','0710000002');
INSERT INTO patients VALUES (3,'Michael','Brown',DATE '1992-03-14','0710000003');
INSERT INTO patients VALUES (4,'Emma','Johnson',DATE '1988-12-01','0710000004');
INSERT INTO patients VALUES (5,'Daniel','Miller',DATE '1995-07-19','0710000005');

INSERT INTO patients VALUES (6,'Olivia','Davis',DATE '1991-04-11','0710000006');
INSERT INTO patients VALUES (7,'William','Garcia',DATE '1987-08-23','0710000007');
INSERT INTO patients VALUES (8,'Sophia','Martinez',DATE '1993-02-28','0710000008');
INSERT INTO patients VALUES (9,'James','Rodriguez',DATE '1984-11-17','0710000009');
INSERT INTO patients VALUES (10,'Isabella','Wilson',DATE '1996-06-05','0710000010');

INSERT INTO patients VALUES (11,'Benjamin','Anderson',DATE '1990-09-09','0710000011');
INSERT INTO patients VALUES (12,'Charlotte','Thomas',DATE '1989-10-30','0710000012');
INSERT INTO patients VALUES (13,'Lucas','Taylor',DATE '1997-01-15','0710000013');
INSERT INTO patients VALUES (14,'Amelia','Moore',DATE '1994-05-21','0710000014');
INSERT INTO patients VALUES (15,'Henry','Jackson',DATE '1986-03-03','0710000015');

INSERT INTO patients VALUES (16,'Mia','Martin',DATE '1998-08-12','0710000016');
INSERT INTO patients VALUES (17,'Alexander','Lee',DATE '1992-12-20','0710000017');
INSERT INTO patients VALUES (18,'Harper','Perez',DATE '1983-04-25','0710000018');
INSERT INTO patients VALUES (19,'Ethan','White',DATE '1991-07-07','0710000019');
INSERT INTO patients VALUES (20,'Ella','Harris',DATE '1995-11-11','0710000020');

COMMIT;

-- END::Valid patients with unique phone numbers and birth dates in the past --





-- BEGIN::Specializations must respect specialization_check constraint --

INSERT INTO doctors VALUES (1,'Gregory','House','neurology','0720000001');
INSERT INTO doctors VALUES (2,'Meredith','Grey','cardiology','0720000002');
INSERT INTO doctors VALUES (3,'John','Watson','dermatology','0720000003');
INSERT INTO doctors VALUES (4,'Lisa','Cuddy','pediatrics','0720000004');
INSERT INTO doctors VALUES (5,'Robert','Chase','cardiology','0720000005');

COMMIT;

-- END::Specializations must respect specialization_check constraint --





-- BEGIN::Insert drugs --

INSERT INTO drugs VALUES (1,'Paracetamol','Pfizer');
INSERT INTO drugs VALUES (2,'Ibuprofen','Bayer');
INSERT INTO drugs VALUES (3,'Aspirin','Bayer');
INSERT INTO drugs VALUES (4,'Amoxicillin','GSK');
INSERT INTO drugs VALUES (5,'Metformin','Novartis');
INSERT INTO drugs VALUES (6,'Omeprazole','AstraZeneca');
INSERT INTO drugs VALUES (7,'Loratadine','Pfizer');
INSERT INTO drugs VALUES (8,'Vitamin C','Generic');

COMMIT;

-- END::Insert drugs --





-- BEGIN::Appointment dates must be in the future (trigger validation) --

INSERT INTO appointments VALUES (1,1,1,SYSDATE+5,NULL);
INSERT INTO appointments VALUES (2,2,2,SYSDATE+6,NULL);
INSERT INTO appointments VALUES (3,3,3,SYSDATE+7,NULL);
INSERT INTO appointments VALUES (4,4,4,SYSDATE+8,NULL);
INSERT INTO appointments VALUES (5,5,5,SYSDATE+9,NULL);

INSERT INTO appointments VALUES (6,6,1,SYSDATE+10,NULL);
INSERT INTO appointments VALUES (7,7,2,SYSDATE+11,NULL);
INSERT INTO appointments VALUES (8,8,3,SYSDATE+12,NULL);
INSERT INTO appointments VALUES (9,9,4,SYSDATE+13,NULL);
INSERT INTO appointments VALUES (10,10,5,SYSDATE+14,NULL);

INSERT INTO appointments VALUES (11,11,1,SYSDATE+15,NULL);
INSERT INTO appointments VALUES (12,12,2,SYSDATE+16,NULL);
INSERT INTO appointments VALUES (13,13,3,SYSDATE+17,NULL);
INSERT INTO appointments VALUES (14,14,4,SYSDATE+18,NULL);
INSERT INTO appointments VALUES (15,15,5,SYSDATE+19,NULL);

INSERT INTO appointments VALUES (16,16,1,SYSDATE+20,NULL);
INSERT INTO appointments VALUES (17,17,2,SYSDATE+21,NULL);
INSERT INTO appointments VALUES (18,18,3,SYSDATE+22,NULL);
INSERT INTO appointments VALUES (19,19,4,SYSDATE+23,NULL);
INSERT INTO appointments VALUES (20,20,5,SYSDATE+24,NULL);

COMMIT;

-- END::Appointment dates must be in the future (trigger validation)s --





-- BEGIN::Dosage must be between 1 and 4 --

INSERT INTO prescriptions VALUES (1,1,1,1,1,2);
INSERT INTO prescriptions VALUES (2,2,2,2,2,3);
INSERT INTO prescriptions VALUES (3,3,3,3,3,1);
INSERT INTO prescriptions VALUES (4,4,4,4,4,2);
INSERT INTO prescriptions VALUES (5,5,5,5,5,1);

INSERT INTO prescriptions VALUES (6,1,6,6,1,2);
INSERT INTO prescriptions VALUES (7,2,7,7,2,2);
INSERT INTO prescriptions VALUES (8,3,8,8,3,3);
INSERT INTO prescriptions VALUES (9,4,9,9,4,2);
INSERT INTO prescriptions VALUES (10,5,10,10,5,1);

INSERT INTO prescriptions VALUES (11,1,11,11,6,2);
INSERT INTO prescriptions VALUES (12,2,12,12,7,1);
INSERT INTO prescriptions VALUES (13,3,13,13,8,2);
INSERT INTO prescriptions VALUES (14,4,14,14,1,3);
INSERT INTO prescriptions VALUES (15,5,15,15,2,1);

COMMIT;

-- END::Dosage must be between 1 and 4 --





-- BEGIN::SELECT * FROM <table>

SELECT * FROM appointments;
SELECT * FROM doctors;
SELECT * FROM drugs;
SELECT * FROM patients;
SELECT * FROM prescriptions;

-- END::SELECT * FROM <table>





-- BEGIN::Update diagnostic after appointment consultation --

UPDATE appointments
SET diagnostic='Migraine diagnosed'
WHERE id=1;

-- END:: Update diagnostic after appointment consultation --





-- BEGIN::Update phone number --

UPDATE patients
SET phone_number='0790000002'
WHERE id=2;

COMMIT;

-- END::Update phone number --





-- BEGIN::Fail update on patients --

-- Attempt to set birth date in the future
-- This will FAIL because trigger check_born_date forbids future birth dates
UPDATE patients
SET born_date = SYSDATE + 10
WHERE id = 3;

-- END::Fail update on patients --





-- BEGIN::Fail update on prescriptions --

-- Attempt to set invalid dosage
-- This will FAIL because dosage_check allows values only between 1 and 4
UPDATE prescriptions
SET dosage = 10
WHERE id = 1;

-- END::Fail update on prescriptions --





-- BEGIN::Insert temporary drug then delete it --

INSERT INTO drugs VALUES (99,'TestDrug','TestCompany');

DELETE FROM drugs
WHERE id=99;

COMMIT;

-- END::Insert temporary drug then delete it --






-- BEGIN:: Delete that fails for patients

-- Attempt to delete patient referenced in appointments
-- This will FAIL because of fk_appointments_patient
DELETE FROM patients
WHERE id=1;

-- END:: Delete that fails for patients





-- BEGIN:: Delete that fails for appointments

-- Attempt to delete appointment referenced in prescriptions
-- This will FAIL because of fk_prescriptions_appointment
DELETE FROM appointments
WHERE id=1;

-- BEGIN:: Delete that fails for appointments





-- BEGIN::DELETE FROM <table> --

-- Delete all prescriptions first to avoid cascade
-- prescriptions references doctors, patients, appointments and drugs
DELETE FROM prescriptions;

-- Delete all appointments
-- appointments references patients and doctors
DELETE FROM appointments;

-- Delete all drugs
DELETE FROM drugs;

-- Delete all doctors
DELETE FROM doctors;

-- Delete all patients
DELETE FROM patients;

COMMIT;

-- END::DELETE FROM <table> --





-- BEGIN::DROP TABLE <table> --

-- Drop prescriptions table first because it depends on other tables
DROP TABLE prescriptions;

-- Drop appointments table
DROP TABLE appointments;

-- Drop drugs table
DROP TABLE drugs;

-- Drop doctors table
DROP TABLE doctors;

-- Drop patients table
DROP TABLE patients;

-- END::DROP TABLE <table> --