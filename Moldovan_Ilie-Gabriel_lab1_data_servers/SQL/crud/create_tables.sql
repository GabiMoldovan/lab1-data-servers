CREATE TABLE patients (
    id NUMBER PRIMARY KEY,
    first_name VARCHAR2(64) NOT NULL,
    last_name VARCHAR2(32) NOT NULL,
    born_date DATE NOT NULL, -- must be <= now()
    phone_number VARCHAR2(16) UNIQUE NOT NULL
);

-- BEGIN::add comments on patients table --

COMMENT ON TABLE patients IS 'Stores patient information';
COMMENT ON COLUMN patients.born_date IS 'The patients birthday';
COMMENT ON COLUMN patients.phone_number IS 'The patients phone number. It is unique';

-- END::add comments on patients table --

CREATE TABLE doctors (
    id NUMBER PRIMARY KEY,
    first_name VARCHAR2(64) NOT NULL,
    last_name VARCHAR2(32) NOT NULL,
    specialization VARCHAR2(64) NOT NULL,
    phone_number VARCHAR2(16) UNIQUE NOT NULL,
    
    CONSTRAINT specialization_check -- specialization must be one of those
    CHECK (specialization IN ('cardiology', 'neurology', 'dermatology', 'pediatrics'))
);

-- BEGIN::add comments on doctors table --

COMMENT ON TABLE doctors IS 'Stores doctors information';
COMMENT ON COLUMN doctors.specialization IS 'The doctors specialization. Column is enum';
COMMENT ON COLUMN doctors.phone_number IS 'The doctors phone number. It is unique';


-- END::add comments on doctors table --

CREATE TABLE appointments (
    id NUMBER PRIMARY KEY,
    
    patient_id NUMBER NOT NULL,
    CONSTRAINT fk_appointments_patient
        FOREIGN KEY (patient_id) 
        REFERENCES patients(id),
    
    doctor_id NUMBER NOT NULL,
    CONSTRAINT fk_appointments_doctor
        FOREIGN KEY (doctor_id)
        REFERENCES doctors(id),
        
    appointment_date DATE NOT NULL, -- must be > now()
    diagnostic VARCHAR2(512)
);

-- BEGIN::add comments on appointments table --

COMMENT ON TABLE appointments IS 'Stores appointments information for a doctor consulting a patient';
COMMENT ON COLUMN appointments.appointment_date IS 'The date for the appointment';
COMMENT ON COLUMN appointments.diagnostic IS 'The diagnostic given by the doctor when the appointment ended';

-- END::add comments on appointments table --


CREATE TABLE drugs (
    id NUMBER PRIMARY KEY,
    name VARCHAR2(128) NOT NULL,
    producer VARCHAR2(128) NOT NULL
);

-- BEGIN::add comments on drugs table --

COMMENT ON TABLE drugs IS 'Stores drugs information';
COMMENT ON COLUMN drugs.producer IS 'The firm that produces that drug';

-- END::add comments on drugs table --

CREATE TABLE prescriptions (
    id NUMBER PRIMARY KEY,
    
    doctor_id NUMBER NOT NULL,
    CONSTRAINT fk_prescriptions_doctor
        FOREIGN KEY (doctor_id)
        REFERENCES doctors(id),
    
    patient_id NUMBER NOT NULL,
    CONSTRAINT fk_prescriptions_patient
        FOREIGN KEY (patient_id) 
        REFERENCES patients(id),
        
    appointment_id NUMBER NOT NULL,
    CONSTRAINT fk_prescriptions_appointment
        FOREIGN KEY (appointment_id) 
        REFERENCES appointments(id),
        
    drug_id NUMBER NOT NULL,
    CONSTRAINT fk_prescriptions_drug
        FOREIGN KEY (drug_id)
        REFERENCES drugs(id),
    
    dosage NUMBER NOT NULL,
    
    CONSTRAINT dosage_check
    CHECK (dosage BETWEEN 1 AND 4)
);

-- BEGIN::add comments on prescriptions table --

COMMENT ON TABLE prescriptions IS 'Stores prescriptions information given by the doctor after an appointment';
COMMENT ON COLUMN prescriptions.drug_id IS 'The drug that the patient needs to take';
COMMENT ON COLUMN prescriptions.dosage IS 'How many times does the patient needs to take the treatment per day';

-- END::add comments on prescriptions table --