-- BEGIN::Percentile selection procedure

/*

Description:
This stored procedure selects records that fall within the central
percentile interval of a numeric distribution for each category.

The procedure receives:
p - percentage of the distribution to analyze
numeric_column - the numeric column used for ordering and percentile calculation
category_column - the column used to group data into categories


Algorithm:

1. Orders rows by the numeric column.
2. Assigns a row number (ROW_NUMBER) inside each category
3. Counts the total number of rows in each category.
4. Calculates the central percentile interval defined as: (50 − p/2)%  <=>  (50 + p/2)%
5. Selects rows whose positions fall inside this central interval
6. Displays the selected rows ordered by the numeric value in
   descending order.

Dynamic SQL is used because the numeric column and category column
are provided as parameters, allowing the procedure to work with
different columns without modifying the procedure itself

Example:
If p = 20, the procedure will select rows located between the
40th percentile and the 60th percentile for each category

FLOOR and CEIL are used when calculating row limits because the
percentile boundaries may result in non-integer positions when the
number of rows per category is small
*/

CREATE OR REPLACE PROCEDURE select_central_percentile (
    p NUMBER,
    numeric_column VARCHAR2,
    category_column VARCHAR2
)
IS
    -- Variable used to store the dynamically generated SQL query
    -- The query is constructed dynamically because the column names
    -- are received as parameters
    v_sql VARCHAR2(4000);
    
    -- Reference cursor used to execute the dynamic SQL statement
    -- and iterate through the result set
    rc SYS_REFCURSOR;

    -- Variables used to store values fetched from the cursor
    -- v_category will hold the category column value
    -- v_value will hold the numeric column value
    v_category NUMBER;
    v_value NUMBER;
BEGIN

    -- Construct the dynamic SQL query
    -- The column names are concatenated into the query string
    -- because SQL does not allow column names to be passed directly
    -- as parameters
    v_sql :=
    'SELECT ' || category_column || ', ' || numeric_column || '
     FROM (
         SELECT ' || category_column || ',
                ' || numeric_column || ',
                ROW_NUMBER() OVER (PARTITION BY ' || category_column || 
                ' ORDER BY ' || numeric_column || ') AS rn,
                COUNT(*) OVER (PARTITION BY ' || category_column || ') AS total_count
         FROM prescriptions
     )
     WHERE rn BETWEEN FLOOR(total_count * (0.5 - ' || p || '/200)) -- because percentile boundaries may produce non-integer row positions when the
                  AND CEIL(total_count * (0.5 + ' || p || '/200))  -- number of rows in a category is small, so floor and ceil ensure valid row selection
     ORDER BY ' || numeric_column || ' DESC';

    -- Execute the dynamically constructed SQL query and associate
    -- the result set with the reference cursor "rc"
    OPEN rc FOR v_sql;

    -- Start looping through the rows returned by the cursor
    LOOP
        -- Fetch the next row from the cursor into the variables
        -- v_category (category column value)
        -- v_value (numeric column value)
        FETCH rc INTO v_category, v_value;
        
        -- Exit the loop when there are no more rows to fetch
        EXIT WHEN rc%NOTFOUND;

        -- Display the fetched values using DBMS_OUTPUT
        -- This prints the category and numeric value of the selected record
        DBMS_OUTPUT.PUT_LINE(
            'Doctor: ' || v_category ||
            ' Dosage: ' || v_value
        );
        
    -- Continue looping until all rows are processed
    END LOOP;
    
    -- Close the cursor to release database resources
    CLOSE rc;

END;
/



-- to show the text sent by DBMS_OUTPUT.PUT_LINE
SET SERVEROUTPUT ON;

BEGIN
    select_central_percentile(20, 'dosage', 'doctor_id');
END;
/

-- END::Percentile selection procedure





-- BEGIN::View with accessible procedures --

CREATE OR REPLACE VIEW usable_procedures_by_user AS
SELECT
    owner AS schema_name,
    object_name AS procedure_name
FROM all_procedures
WHERE object_type = 'PROCEDURE';



SELECT *FROM usable_procedures_by_user;

-- END::View with accessible procedures --