-- BEGIN::Tables created in the current schema

-- Retrieve the list of tables created by the current user
SELECT table_name
FROM user_tables
ORDER BY table_name;

-- END::Tables created in the current schema



-- BEGIN::Tables accessible to the current user

-- Retrieve the list of tables that the current user has access to
SELECT owner, table_name
FROM all_tables
ORDER BY owner, table_name;

-- END::Tables accessible to the current user



-- BEGIN::Constraints defined in the schema

-- Retrieve constraints defined in the current schema
-- Constraint types:
-- P = Primary Key
-- R = Foreign Key
-- U = Unique
-- C = Check

SELECT
    constraint_name,
    constraint_type,
    table_name,
    status
FROM user_constraints
ORDER BY table_name, constraint_name;

-- END::Constraints defined in the schema



-- BEGIN::Indexes defined in the schema

-- Retrieve indexes created in the current schema
SELECT
    index_name,
    table_name,
    uniqueness
FROM user_indexes
ORDER BY table_name, index_name;

-- END::Indexes defined in the schema



-- BEGIN::Columns of a specific table

-- Retrieve column names and data types for the PATIENTS table
SELECT
    column_name,
    data_type,
    data_length
FROM user_tab_columns
WHERE table_name = 'PATIENTS'
ORDER BY column_id;

-- END::Columns of a specific table