
/* stats.sql   HOME PAGE: the numbers across the top      (Part 4, Step 5 of the guide)
   Returns ONE row. Each column becomes one number on the page, and the
   column's alias (the name after AS, in double quotes) is its label.
   Placeholders: none.
   Each number comes from its own small SELECT inside parentheses,
   called a subquery.

   The library version: projects/library_example/queries/stats.sql
   Write your SQL below this comment. */

-- Count the total servers, data centers, active servers, and maintenance records.
SELECT
    (SELECT COUNT(*) FROM servers) AS "Total Servers",
    (SELECT COUNT(*) FROM datacenters) AS "Data Centers",
    (SELECT COUNT(*) FROM servers
        WHERE status = 'Active') AS "Active Servers",
    (SELECT COUNT(*) FROM maintenance_records) AS "Maintenance Records";


