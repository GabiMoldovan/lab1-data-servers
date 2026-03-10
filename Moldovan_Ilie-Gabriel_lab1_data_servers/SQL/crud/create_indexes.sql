-- BEGIN::Indexes on foreign keys --

-- Index on appointments(patient_id)
-- Improves performance when retrieving appointments for a specific patient
-- and helps optimize joins between appointments and patients tables
CREATE INDEX idx_appointments_patient 
ON appointments(patient_id);


-- Index on appointments(doctor_id)
-- Improves performance when retrieving appointments for a specific doctor
-- and optimizes joins between appointments and doctors tables
CREATE INDEX idx_appointments_doctor
ON appointments(doctor_id);


-- Index on prescriptions(doctor_id)
-- Speeds up queries that retrieve prescriptions written by a specific doctor
-- and improves join performance with the doctors table
CREATE INDEX idx_prescriptions_doctor
ON prescriptions(doctor_id);


-- Index on prescriptions(patient_id)
-- Improves performance when retrieving prescriptions for a specific patient
-- and optimizes joins with the patients table
CREATE INDEX idx_prescriptions_patient
ON prescriptions(patient_id);


-- Index on prescriptions(appointment_id)
-- Improves performance when retrieving prescriptions associated with a specific appointment
-- and helps optimize joins with the appointments table
CREATE INDEX idx_prescriptions_appointment
ON prescriptions(appointment_id);
-- END::Indexes on foreign keys --



-- Index on drugs(producer)
-- Improves performance when searching drugs by their producer
CREATE INDEX idx_drug_producer ON drugs(producer);



-- Index on prescriptions(drug_id)
-- Improves performance when retrieving prescriptions that reference a specific drug
-- and optimizes joins between prescriptions and drugs tables
CREATE INDEX idx_prescriptions_drug
ON prescriptions(drug_id);