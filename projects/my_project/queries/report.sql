
/* report.sql   REPORT PAGE: a summary with GROUP BY      (Part 4, Step 10 of the guide)
   Returns one row per group. If the LAST column is a number, the page
   also draws a bar for it, so put the number you want to compare last.
   Placeholders: none.

   The library version: projects/library_example/queries/report.sql
   Write your SQL below this comment. */

-- Summarize server counts and average hardware resources by operating system.
SELECT
    operating_system AS "Operating System",
    ROUND(AVG(cpu_cores), 2) AS "Avg. CPU Cores",
    ROUND(AVG(ram_gb), 2) AS "Avg. RAM (GB)",
    ROUND(AVG(storage_gb), 2) AS "Avg. Storage (GB)",
    COUNT(*) AS "Total Servers"
FROM servers
GROUP BY operating_system
ORDER BY COUNT(*) DESC, operating_system ASC;
