# EcoSystems

Monitoring system made with Arduino to monitor an aquaponic system. This project is named EcoSystems for the simple fact that an aquaponic system is a small ecosystem and, as all ecosystems, it's important to keep an eye on it.

An ecosystem is a community of living organisms (plants, animals and microbes) in conjunction with the nonliving components of their environment (things like air, water and mineral soil), interacting as a system.
http://en.wikipedia.org/wiki/Ecosystem

Arduino code: https://github.com/eoto88/Arduino-EcoSystem

![EcoSystems dashboard: instances with their status switches, logs and to-dos](docs/screenshots/dashboard.png)

![Live page of an instance: status switches and gauges for each group of sensors](docs/screenshots/live.png)

## About

Personal project (2014-2017): a monitoring system for an aquaponics setup. An Arduino
collects sensor data, which is stored through a PHP REST API with a MySQL
database and displayed in a web dashboard with charts.

**Stack:** PHP, MySQL, JavaScript, Arduino · REST API · cron jobs for
backups and daily checks

> This is an older personal project, kept here as an example of my work.
> It is no longer actively maintained.

## Demo with Docker
```
docker compose up --build -d
```
Then open http://localhost:8080 and log in with **demo / demo**.

* `docker/db/01-schema.sql`: the database schema, rebuilt from the models (`project_files/ecosystems.sql` is out of date).
* `docker/db/02-seed.sql`: 4 demo instances with 7 days of readings, logs and to-dos. A MariaDB event adds a reading every minute, so the heartbeats stay green.
* Readings are stored in local time and compared with the browser's clock: set `TZ` if you are not on `America/Montreal` (`TZ=Europe/Paris docker compose up -d`).
* To start over with fresh data: `docker compose down -v && docker compose up --build -d`.

## Installation
1. Create directory application/cache and it must be writable.
2. Create directory application/logs and it must be writable.
3. Import the database structure in MySQL
4. Rename the file application/config/database.template.php to database.php and add your database configurations.
5. Rename template.htaccess to .htaccess
6. Add cron tasks
    * [ 0 6 * * 0 ] php index.php --task=Cron --action=backupLastDays
    * [ 0 5 * * * ] php index.php --task=Cron --action=checkTodos

7. Rename /assets/js/config.template.js to config.js and change for you firebase configs

### bootstrap.php
* SALT
*

To configure the web application, you need to copy the application/config*.template.php to application/config/*.php

Ex: database.template.php => database.php

## API

Additionnal fields
[addFields=params,data]

Filters
[filters=header:eq:1]

* /api/instances
* /api/instances/:id
* /api/instances/:id/groups
* /api/instances/{0}/groups
* /api/instances/{0}/groups/{1}
* /api/instances/{0}/params
* /api/instances/{0}/params/{1}
* /api/instances/{0}/params/{1}/data
* /api/instances/{0}/params/{1}/data/{2}