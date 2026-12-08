
# IT Infrastructure Inventory

**Live site:**[IT Infrastructure Inventory](https://it-infrastructure-inventory.onrender.com)

**Built by:** Christopher Sneed, CIS 4720

IT Infrastructure Inventory is a centralized inventory system designed to help IT administrators manage enterprise servers, data center locations, hardware specifications, and server maintenance history. The application allows users to browse, search, report on, and register physical and virtual servers.

## Database design

![ER diagram](erd.png)

| Table | What one row is |
|---|---|
| datacenters | A data center with its name, city, and state. |
| servers | A physical or virtual server with its hardware specifications, operating system, status, deployment date, and assigned data center. |
| maintenance_records | A maintenance activity performed on a server, including the date, type of maintenance, technician, and description. |

The database is designed in third normal form (3NF) and uses two foreign keys to establish relationships between data centers, servers, and maintenance records.

The database contains 10 data centers, 20 servers, and 30 maintenance records. All sample data is fictional and was created for educational purposes.

## Application features

- Dashboard displaying server, data center, active server, and maintenance record totals.
- Server inventory with detailed hardware specifications and operating system information.
- Individual server details and maintenance history.
- Search by hostname, operating system, or data center.
- Reports showing server counts and average hardware resources grouped by operating system.
- Server registration form with dropdown menus for data center, server type, and status.

## SQL view and trigger

### View: vw_server_inventory

Combines server specifications and data center information into a reusable virtual table. This simplifies queries that require information from both tables without duplicating the underlying data.

### Trigger: trg_validate_maintenance_date

Prevents new maintenance records from being inserted when the maintenance date is earlier than the server's deployment date. This helps maintain accurate and consistent maintenance records.

## Testing and validation

The project successfully passed all 15 automated database checks with no errors.

Additional testing confirmed that:

- New servers can be registered through the website.
- Dropdown selections are correctly saved in the database.
- The server inventory view returns all 20 seeded servers.
- The maintenance date trigger accepts valid maintenance records.
- The maintenance date trigger rejects records dated before a server's deployment.

## Generative AI review

The Generative AI review of the database design is available here:

[ER Diagram AI Review](erd-ai-review.pdf)

---

## About this starter

This is a small Flask web app where **you write the database and the SQL**. The Python and the web pages are already done. Every page runs one SQL file that you write:

| Page | What it shows | Your SQL file |
|---|---|---|
| Home | Numbers across the top | `queries/stats.sql` |
| Browse | Every item, as a table | `queries/list.sql` |
| Detail | One item, plus related rows | `queries/detail.sql`, `queries/detail_related.sql` |
| Search | Items matching the search words | `queries/search.sql` |
| Report | A summary with GROUP BY | `queries/report.sql` |
| Add | A form that inserts a new row | `queries/add.sql` (plus `settings.py`) |

Underneath them all are `schema.sql` (your tables) and `seed.sql` (your sample rows). The app builds a fresh SQLite database from those two files every time it starts.

It comes with a finished example, **Valley Library**, in `projects/library_example`. You will build the same set of pages for a topic you choose, in `projects/my_project`.

## The guide

Work through these in order. Each one is a numbered list of steps.

1. [Before you start](docs/01-before-you-start.md): install the tools and make your accounts
2. [Get your copy](docs/02-get-your-copy.md): copy this starter to your GitHub and open it in VS Code
3. [Run the example](docs/03-run-the-example.md): start the app and see how the pages and SQL files fit together
4. [Write your SQL](docs/04-write-your-sql.md): plan your topic, then fill in each file
5. [Save to GitHub](docs/05-save-to-github.md): commit and push your work
6. [Deploy to Render](docs/06-deploy-to-render.md): put your site on the internet for free
7. [Add it to your Capstone page](docs/07-add-to-capstone-page.md): showcase it on the class site
8. [Troubleshooting](docs/08-troubleshooting.md): fixes for the problems students hit most

## Commands you will use

Run these in the VS Code terminal, inside this folder.

| Command | What it does |
|---|---|
| `python app.py` | Starts the website at [http://127.0.0.1:5000](http://127.0.0.1:5000) (stop it with Ctrl + C) |
| `python check.py` | Checks your project against every requirement |
| `python try_sql.py scratch.sql` | Runs the SQL in a file and prints the result as a table |
| `python try_sql.py projects/my_project/queries/detail.sql id=3` | Runs a query file with a value for its placeholder |

On a Mac, type `python3` instead of `python`.

## Requirements checklist

`python check.py` tests most of these for you.

- [x] A topic of your own, with `settings.py` filled in
- [x] At least 3 tables in third normal form, each with a primary key
- [x] At least 2 foreign keys linking the tables
- [x] At least 10 rows in every table
- [x] All seven query files written, and every page working
- [x] Search uses the `:term` placeholder (never text pasted into the SQL)
- [x] An ER diagram saved as `erd.png` and shown in this README
- [x] The Generative AI review of your ER diagram saved as `erd-ai-review.pdf`, next to `erd.png`
- [x] **CIS 4720:** at least one view and one trigger
- [x] Every SQL statement has a short comment above it, in your own words
- [x] The top of this README filled in
- [x] Your work pushed to GitHub, deployed on Render, and added to your Capstone page