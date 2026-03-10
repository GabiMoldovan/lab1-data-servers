-- Forces born_date on patients to be <= SYSDATE
CREATE OR REPLACE TRIGGER check_born_date
BEFORE INSERT OR UPDATE ON patients
FOR EACH ROW
BEGIN
    IF :NEW.born_date > SYSDATE THEN
        RAISE_APPLICATION_ERROR(-20001, 'Born date must be in the past!');
    END IF;
END;
/


-- Forces appointments date to be > SYSDATE (that means that appointments must be in the future)
CREATE OR REPLACE TRIGGER check_appointments_date
BEFORE INSERT OR UPDATE ON appointments
FOR EACH ROW
BEGIN
    IF :NEW.appointment_date <= SYSDATE THEN
        RAISE_APPLICATION_ERROR(-20001, 'Appointment date must be in the future!');
    END IF;
END;
/

