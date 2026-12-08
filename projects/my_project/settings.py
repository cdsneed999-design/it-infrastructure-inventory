
# YOUR project's names and labels. Fill these in during Part 4, Step 2 of
# the guide (docs/04-write-your-sql.md). Change only the text inside the
# quotes. projects/library_example/settings.py shows every one filled in.

SITE_NAME = "IT Infrastructure Inventory"
TAGLINE = "A centralized inventory system for managing enterprise servers, data center locations, and server maintenance history."
ICON = "server"

YOUR_NAME = "Christopher Sneed"
COURSE = "CIS 4720"
GITHUB_URL = "https://github.com/cdsneed999-design/it-infrastructure-inventory"

# What one row on the Browse page is called.
ITEM = "server"
ITEMS = "servers"

BROWSE_TITLE = "Server Inventory"
BROWSE_INTRO = "Browse all registered servers. Click a server to view its specifications and maintenance history."

DETAIL_RELATED_TITLE = "Maintenance History"
DETAIL_RELATED_EMPTY = "No maintenance records have been recorded for this server."

SEARCH_HINT = "Search by hostname, operating system, or data center"

REPORT_TITLE = "Servers by Operating System"
REPORT_INTRO = "View the number of servers and their average resource allocations grouped by operating system."

ADD_TITLE = "Register a Server"

# One entry for each box on the Add page, in the order they should appear.
# The name must match a placeholder in queries/add.sql (name "title" fills
# :title). Leave this list empty until you reach Step 11 of Part 4.
#
#   type "text"    a text box
#   type "number"  a number box
#   type "date"    a date picker, saved as YYYY-MM-DD
#   type "select"  a dropdown, filled by the query file named in "options"
#
# Example, from the library:
#   ADD_FORM = [
#       {"name": "title", "label": "Title", "type": "text", "required": True},
#       {"name": "author_id", "label": "Author", "type": "select",
#        "options": "queries/add_options.sql", "required": True},
#       {"name": "pages", "label": "Pages", "type": "number"},
#   ]
ADD_FORM = [
    {"name": "hostname", "label": "Hostname", "type": "text",
     "required": True},
    {"name": "datacenter_id", "label": "Data Center", "type": "select",
     "options": "queries/add_options.sql", "required": True},
    {"name": "operating_system", "label": "Operating System", "type": "text",
     "required": True},
    {"name": "server_type", "label": "Server Type", "type": "select",
     "options": "queries/add_server_type_options.sql", "required": True},
    {"name": "cpu_cores", "label": "CPU Cores", "type": "number",
     "required": True},
    {"name": "ram_gb", "label": "RAM (GB)", "type": "number",
     "required": True},
    {"name": "storage_gb", "label": "Storage (GB)", "type": "number",
     "required": True},
    {"name": "status", "label": "Status", "type": "select",
     "options": "queries/add_status_options.sql", "required": True},
    {"name": "deployment_date", "label": "Deployment Date", "type": "date",
     "required": True},
]