/* list.sql   BROWSE PAGE: every item in a table      (Part 4, Step 6 of the guide)
   Returns many rows. Must include a column named id: the page hides it
   and uses it to link each row to its detail page. Every other column
   is shown, with its alias as the column heading.
   Placeholders: none.

   The library version: projects/library_example/queries/list.sql
   Write your SQL below this comment. */

-- Use the server inventory view to display all servers in alphabetical order.
SELECT
    server_id AS id,
    hostname AS "Hostname",
    datacenter_name AS "Data Center",
    operating_system AS "Operating System",
    server_type AS "Server Type",
    cpu_cores AS "CPU Cores",
    ram_gb AS "RAM (GB)",
    storage_gb AS "Storage (GB)",
    status AS "Status"
FROM vw_server_inventory
ORDER BY hostname;