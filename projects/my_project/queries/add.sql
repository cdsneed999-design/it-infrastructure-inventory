
/* add.sql   ADD PAGE: saves the form as a new row      (Part 4, Step 11 of the guide)
   One INSERT. Each placeholder matches the "name" of a box in ADD_FORM in
   settings.py: a box named "title" fills :title. An empty box arrives as
   NULL. Leave the primary key out, so SQLite numbers the new row itself.
   Placeholders: one for each box in ADD_FORM, written :name

   The library version: projects/library_example/queries/add.sql
   Write your SQL below this comment. */

-- Register a new server and convert numeric dropdown selections into text.
INSERT INTO servers (
    hostname,
    datacenter_id,
    operating_system,
    server_type,
    cpu_cores,
    ram_gb,
    storage_gb,
    status,
    deployment_date
)
VALUES (
    :hostname,
    :datacenter_id,
    :operating_system,
    CASE CAST(:server_type AS TEXT)
        WHEN '1' THEN 'Physical'
        WHEN '2' THEN 'Virtual'
        WHEN 'Physical' THEN 'Physical'
        WHEN 'Virtual' THEN 'Virtual'
    END,
    :cpu_cores,
    :ram_gb,
    :storage_gb,
    CASE CAST(:status AS TEXT)
        WHEN '1' THEN 'Active'
        WHEN '2' THEN 'Maintenance'
        WHEN '3' THEN 'Retired'
        WHEN 'Active' THEN 'Active'
        WHEN 'Maintenance' THEN 'Maintenance'
        WHEN 'Retired' THEN 'Retired'
    END,
    :deployment_date
);
