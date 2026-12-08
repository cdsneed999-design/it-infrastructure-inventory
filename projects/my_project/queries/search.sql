
/* search.sql   SEARCH PAGE: rows that match what the visitor typed      (Part 4, Step 9 of the guide)
   Returns many rows, with a column named id, just like list.sql.
   Placeholders:  :term   the words typed in the search box
   '%' || :term || '%' glues a % on each side of the search words, so
   LIKE finds them anywhere in the text. || is how SQLite joins text
   (MySQL uses CONCAT). In SQLite, LIKE ignores upper and lower case.
   The words go in through the :term placeholder, never pasted into the
   SQL itself. That is what keeps the search safe from SQL injection.

   The library version: projects/library_example/queries/search.sql
   Write your SQL below this comment. */

-- Search for servers by hostname, operating system, or data center name.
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
WHERE s.hostname LIKE '%' || :term || '%'
    OR s.operating_system LIKE '%' || :term || '%'
    OR d.name LIKE '%' || :term || '%'
ORDER BY s.hostname;
