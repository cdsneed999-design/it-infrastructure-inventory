
/* ==========================================================================
   schema.sql   YOUR TABLES                        (Part 4, Step 3 of the guide)
   The app runs this file first, every time it starts.

   Requirements
     * At least 3 tables, in third normal form.
     * Every table has a primary key:      some_id INTEGER PRIMARY KEY
     * At least 2 foreign keys linking the tables:
           FOREIGN KEY (author_id) REFERENCES authors(author_id)
     * Parent tables first. A table can only point at a table created
       above it.
     * CIS 4720 also: at least one CREATE VIEW and one CREATE TRIGGER,
       added at the bottom of this file in Part 4, Step 12.

   SQLite notes, if you are used to MySQL
     * INTEGER PRIMARY KEY numbers the rows for you. No AUTO_INCREMENT.
     * Use TEXT for words and dates (dates as 'YYYY-MM-DD'), INTEGER for
       whole numbers, REAL for decimals.
     * End every statement with a semicolon.

   Look at projects/library_example/schema.sql for a finished example.
   Write your CREATE TABLE statements below this line.
   ========================================================================== */

-- Create a table to store data center names and locations.
CREATE TABLE datacenters (
    datacenter_id INTEGER PRIMARY KEY,
    name TEXT NOT NULL,
    city TEXT NOT NULL,
    state TEXT NOT NULL
);

-- Create a table to store server specifications and data center assignments.
CREATE TABLE servers (
    server_id INTEGER PRIMARY KEY,
    hostname TEXT NOT NULL UNIQUE,
    datacenter_id INTEGER NOT NULL,
    operating_system TEXT NOT NULL,
    server_type TEXT NOT NULL
        CHECK (server_type IN ('Physical', 'Virtual')),
    cpu_cores INTEGER NOT NULL CHECK (cpu_cores > 0),
    ram_gb INTEGER NOT NULL CHECK (ram_gb > 0),
    storage_gb INTEGER NOT NULL CHECK (storage_gb > 0),
    status TEXT NOT NULL
        CHECK (status IN ('Active', 'Maintenance', 'Retired')),
    deployment_date TEXT NOT NULL,
    FOREIGN KEY (datacenter_id)
        REFERENCES datacenters(datacenter_id)
);

-- Create a table to track maintenance performed on individual servers.
CREATE TABLE maintenance_records (
    maintenance_id INTEGER PRIMARY KEY,
    server_id INTEGER NOT NULL,
    maintenance_date TEXT NOT NULL,
    maintenance_type TEXT NOT NULL,
    technician TEXT NOT NULL,
    description TEXT NOT NULL,
    FOREIGN KEY (server_id)
        REFERENCES servers(server_id)
);

-- Part 4, Step 12: Views and Triggers

-- Create a reusable view combining server specifications and data center information.
CREATE VIEW vw_server_inventory AS
SELECT
    s.server_id,
    s.hostname,
    s.datacenter_id,
    d.name AS datacenter_name,
    d.city,
    d.state,
    s.operating_system,
    s.server_type,
    s.cpu_cores,
    s.ram_gb,
    s.storage_gb,
    s.status,
    s.deployment_date
FROM servers AS s
INNER JOIN datacenters AS d
    ON s.datacenter_id = d.datacenter_id;

-- Prevent new maintenance records from being dated before the server was deployed.
CREATE TRIGGER trg_validate_maintenance_date
BEFORE INSERT ON maintenance_records
FOR EACH ROW
WHEN NEW.maintenance_date < (
    SELECT deployment_date
    FROM servers
    WHERE server_id = NEW.server_id
)
BEGIN
    SELECT RAISE(ABORT, 'Maintenance date cannot be before server deployment date.');
END;
