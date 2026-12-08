
/* add_server_type_options.sql
   ADD PAGE: the choices in the server type dropdown.
   Returns two columns: the value saved and the text displayed.
   Placeholders: none. */

-- Provide numeric choices for the valid server types.
SELECT 1 AS id, 'Physical' AS label
UNION ALL
SELECT 2 AS id, 'Virtual' AS label;
