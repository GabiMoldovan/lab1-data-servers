-- BEGIN::Procedure that displays source code of a procedure --

-- Enable the display of text produced by DBMS_OUTPUT.PUT_LINE
-- Without this command, the printed lines would not appear in the output
SET SERVEROUTPUT ON;

-- Anonymous PL/SQL block used to call the stored procedure
-- and process the returned cursor
DECLARE

    -- Reference cursor that will store the result returned
    -- by the procedure show_procedure_source
    v_cursor SYS_REFCURSOR;

    -- Variable used to store each line of the procedure source code
    v_text   VARCHAR2(4000);

BEGIN

    -- Call the procedure and pass the schema name and procedure name
    -- The procedure returns a cursor containing the source code
    -- of the specified procedure
    show_procedure_source(
        'ILIE_MOLDOVAN_BD',
        'SELECT_CENTRAL_PERCENTILE',
        v_cursor
    );

    -- Loop through all rows returned by the cursor
    LOOP

        -- Fetch the next line of source code from the cursor
        FETCH v_cursor INTO v_text;

        -- Exit the loop when there are no more rows to read
        EXIT WHEN v_cursor%NOTFOUND;

        -- Display the fetched line of code using DBMS_OUTPUT
        DBMS_OUTPUT.PUT_LINE(v_text);

    END LOOP;

    -- Close the cursor to release database resources
    CLOSE v_cursor;

END;
/

-- END::Procedure that displays source code of a procedure --