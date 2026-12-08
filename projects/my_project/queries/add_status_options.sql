
/* add_status_options.sql
   ADD PAGE: the choices in the server status dropdown.
   Returns two columns: the value saved and the text displayed.
   Placeholders: none. */

-- Provide numeric choices for the valid server statuses.
SELECT 1 AS id, 'Active' AS label
UNION ALL
SELECT 2 AS id, 'Maintenance' AS label
UNION ALL
SELECT 3 AS id, 'Retired' AS label;
