
/* detail.sql   DETAIL PAGE: one item, everything about it      (Part 4, Step 7 of the guide)
   Returns ONE row (or none, if the id does not exist). The first column
   after id becomes the page heading; every other column is listed below
   it with its alias as the label.
   Placeholders:  :id   the id of the row that was clicked

   The library version: projects/library_example/queries/detail.sql
   Write your SQL below this comment. */

-- Display the specifications and data center location of the selected server.
SELECT
    s.server_id AS id,
    s.hostname AS "Hostname",
    d.name AS "Data Center",
    d.city AS "City",
    d.state AS "State",
    s.operating_system AS "Operating System",
    s.server_type AS "Server Type",
    s.cpu_cores AS "CPU Cores",
    s.ram_gb AS "RAM (GB)",
    s.storage_gb AS "Storage (GB)",
    s.status AS "Status",
    s.deployment_date AS "Deployment Date"
FROM servers AS s
INNER JOIN datacenters AS d
    ON s.datacenter_id = d.datacenter_id
WHERE s.server_id = :id;
