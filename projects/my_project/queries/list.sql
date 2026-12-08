
/* list.sql   BROWSE PAGE: every item in a table      (Part 4, Step 6 of the guide)
   Returns many rows. Must include a column named id: the page hides it
   and uses it to link each row to its detail page. Every other column
   is shown, with its alias as the column heading.
   Placeholders: none.

   The library version: projects/library_example/queries/list.sql
   Write your SQL below this comment. */

-- Display all servers and their data center names in alphabetical order.
SELECT
    s.server_id AS id,
    s.hostname AS "Hostname",
    d.name AS "Data Center",
    s.operating_system AS "Operating System",
    s.server_type AS "Server Type",
    s.cpu_cores AS "CPU Cores",
    s.ram_gb AS "RAM (GB)",
    s.storage_gb AS "Storage (GB)",
    s.status AS "Status"
FROM servers AS s
INNER JOIN datacenters AS d
    ON s.datacenter_id = d.datacenter_id
ORDER BY s.hostname;
