
/* ==========================================================================
   seed.sql   YOUR SAMPLE ROWS                     (Part 4, Step 4 of the guide)
   The app runs this right after schema.sql, every time it starts. This is
   the data your site shows, so make it realistic.

   Requirements
     * At least 10 rows in every table.
     * Parent rows first: a row must exist before a foreign key points at it.
     * Text and dates go in single quotes: 'Ana Lopez', '2026-03-15'.
       Numbers and NULL do not.
     * A name with an apostrophe doubles it: 'O''Brien'.

   One INSERT can add many rows, separated by commas:
       INSERT INTO authors (author_id, name) VALUES
           (1, 'Jane Austen'),
           (2, 'Mary Shelley');

   Look at projects/library_example/seed.sql for a finished example.
   Write your INSERT statements below this line.
   ========================================================================== */

-- Populate the data centers with fictional facility names and locations.
INSERT INTO datacenters (datacenter_id, name, city, state) VALUES
    (1, 'Central Valley Data Center', 'Fresno', 'California'),
    (2, 'Pacific Data Center', 'Sacramento', 'California'),
    (3, 'Bay Area Data Center', 'San Jose', 'California'),
    (4, 'Sierra Data Center', 'Reno', 'Nevada'),
    (5, 'Desert Data Center', 'Phoenix', 'Arizona'),
    (6, 'Mountain Data Center', 'Denver', 'Colorado'),
    (7, 'Northwest Data Center', 'Portland', 'Oregon'),
    (8, 'Lone Star Data Center', 'Dallas', 'Texas'),
    (9, 'Cascade Data Center', 'Seattle', 'Washington'),
    (10, 'Wasatch Data Center', 'Salt Lake City', 'Utah');

-- Populate the server inventory with physical and virtual servers.
INSERT INTO servers (
    server_id, hostname, datacenter_id, operating_system,
    server_type, cpu_cores, ram_gb, storage_gb,
    status, deployment_date
) VALUES
    (1, 'CV-DC01', 1, 'Windows Server 2022',
        'Virtual', 4, 16, 200, 'Active', '2024-01-15'),
    (2, 'CV-ESXI01', 1, 'VMware ESXi 8.0',
        'Physical', 64, 512, 2000, 'Active', '2024-02-10'),
    (3, 'PAC-DC01', 2, 'Windows Server 2025',
        'Virtual', 4, 16, 200, 'Active', '2025-03-12'),
    (4, 'PAC-DHCP01', 2, 'Windows Server 2022',
        'Virtual', 4, 8, 100, 'Active', '2024-04-20'),
    (5, 'BAY-WEB01', 3, 'Ubuntu 24.04',
        'Virtual', 8, 16, 250, 'Active', '2025-01-18'),
    (6, 'BAY-DB01', 3, 'AlmaLinux 9',
        'Virtual', 16, 64, 1000, 'Active', '2024-06-22'),
    (7, 'SIE-ESXI01', 4, 'VMware ESXi 8.0',
        'Physical', 48, 384, 2000, 'Maintenance', '2024-07-15'),
    (8, 'SIE-DNS01', 4, 'Windows Server 2022',
        'Virtual', 4, 8, 100, 'Active', '2024-08-10'),
    (9, 'DES-MON01', 5, 'Ubuntu 24.04',
        'Virtual', 8, 32, 500, 'Active', '2025-02-14'),
    (10, 'DES-RADIUS01', 5, 'AlmaLinux 9',
        'Virtual', 4, 8, 100, 'Active', '2024-10-01'),
    (11, 'MTN-ESXI01', 6, 'VMware ESXi 8.0',
        'Physical', 64, 768, 4000, 'Active', '2025-01-05'),
    (12, 'MTN-FILE01', 6, 'Windows Server 2025',
        'Virtual', 8, 32, 4000, 'Active', '2025-04-12'),
    (13, 'NW-WEB01', 7, 'Ubuntu 24.04',
        'Virtual', 4, 16, 250, 'Maintenance', '2025-05-10'),
    (14, 'NW-DB01', 7, 'AlmaLinux 9',
        'Virtual', 16, 64, 2000, 'Active', '2024-12-01'),
    (15, 'LS-DC01', 8, 'Windows Server 2025',
        'Virtual', 4, 16, 200, 'Active', '2025-06-15'),
    (16, 'LS-ESXI01', 8, 'VMware ESXi 8.0',
        'Physical', 96, 1024, 4000, 'Active', '2025-07-20'),
    (17, 'CAS-BACKUP01', 9, 'Windows Server 2022',
        'Physical', 16, 64, 16000, 'Active', '2024-03-10'),
    (18, 'CAS-WEB01', 9, 'Ubuntu 24.04',
        'Virtual', 8, 16, 500, 'Active', '2025-08-05'),
    (19, 'WAS-FILE01', 10, 'Windows Server 2022',
        'Virtual', 8, 32, 2000, 'Retired', '2023-09-12'),
    (20, 'WAS-DB01', 10, 'AlmaLinux 9',
        'Virtual', 16, 64, 2000, 'Active', '2026-01-15');

-- Populate the maintenance history with records linked to existing servers.
INSERT INTO maintenance_records (
    maintenance_id, server_id, maintenance_date,
    maintenance_type, technician, description
) VALUES
    (1, 1, '2026-01-12', 'Security Patching',
        'Daniel Brooks', 'Installed monthly Windows security updates.'),
    (2, 1, '2026-03-15', 'System Health Check',
        'Sarah Mitchell', 'Verified Active Directory replication and DNS health.'),
    (3, 2, '2026-02-10', 'Firmware Upgrade',
        'Michael Carter', 'Updated server BIOS and management controller firmware.'),
    (4, 2, '2026-05-18', 'Hypervisor Upgrade',
        'Michael Carter', 'Installed VMware ESXi security patches.'),
    (5, 3, '2026-01-20', 'Security Patching',
        'Daniel Brooks', 'Installed cumulative Windows Server updates.'),
    (6, 3, '2026-04-12', 'System Health Check',
        'Sarah Mitchell', 'Verified domain controller services and replication.'),
    (7, 4, '2026-02-15', 'Configuration Update',
        'James Wilson', 'Updated DHCP scope configuration and reservations.'),
    (8, 5, '2026-03-10', 'Security Patching',
        'Emily Davis', 'Installed Ubuntu operating system security updates.'),
    (9, 5, '2026-06-22', 'Certificate Renewal',
        'Emily Davis', 'Renewed the web server TLS certificate.'),
    (10, 6, '2026-02-18', 'Database Maintenance',
        'Robert Hayes', 'Optimized database indexes and verified integrity.'),
    (11, 6, '2026-07-10', 'Backup Verification',
        'Robert Hayes', 'Performed a successful database restoration test.'),
    (12, 7, '2026-04-05', 'Hardware Replacement',
        'Michael Carter', 'Replaced a failed redundant power supply.'),
    (13, 7, '2026-12-05', 'Firmware Upgrade',
        'Michael Carter', 'Started scheduled firmware maintenance.'),
    (14, 8, '2026-05-12', 'Configuration Update',
        'James Wilson', 'Reviewed DNS forwarding and zone configuration.'),
    (15, 9, '2026-03-18', 'Application Upgrade',
        'Emily Davis', 'Updated the infrastructure monitoring application.'),
    (16, 9, '2026-08-20', 'Security Patching',
        'Emily Davis', 'Installed operating system and application updates.'),
    (17, 10, '2026-04-22', 'Certificate Renewal',
        'Sarah Mitchell', 'Renewed the RADIUS authentication certificate.'),
    (18, 10, '2026-09-15', 'Configuration Update',
        'James Wilson', 'Updated network authentication policies.'),
    (19, 11, '2026-06-10', 'Hypervisor Upgrade',
        'Michael Carter', 'Installed VMware ESXi maintenance updates.'),
    (20, 11, '2026-10-05', 'System Health Check',
        'Michael Carter', 'Verified hardware health and storage connectivity.'),
    (21, 12, '2026-05-18', 'Storage Expansion',
        'Daniel Brooks', 'Expanded virtual disk capacity for file storage.'),
    (22, 12, '2026-08-12', 'Backup Verification',
        'Sarah Mitchell', 'Verified file server backup and recovery procedures.'),
    (23, 13, '2026-12-06', 'Application Upgrade',
        'Emily Davis', 'Started scheduled web application maintenance.'),
    (24, 14, '2026-07-20', 'Database Maintenance',
        'Robert Hayes', 'Reviewed database performance and optimized queries.'),
    (25, 15, '2026-08-15', 'Security Patching',
        'Daniel Brooks', 'Installed monthly Windows Server security updates.'),
    (26, 16, '2026-09-10', 'Firmware Upgrade',
        'Michael Carter', 'Updated network adapter and system firmware.'),
    (27, 17, '2026-10-12', 'Backup Verification',
        'Sarah Mitchell', 'Completed a disaster recovery restoration test.'),
    (28, 17, '2026-11-15', 'Storage Expansion',
        'Michael Carter', 'Expanded backup repository storage capacity.'),
    (29, 19, '2026-10-20', 'Decommissioning',
        'Daniel Brooks', 'Migrated file shares and retired the legacy server.'),
    (30, 20, '2026-11-18', 'Database Maintenance',
        'Robert Hayes', 'Verified database integrity and reviewed performance.');
