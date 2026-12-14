-- Demo data for screenshots. Login: demo / demo
-- (Auth_ES compares the password in clear text, so it is stored as is.)

SET NAMES utf8mb4;

INSERT INTO `user` (id_user, username, name, email, password) VALUES
  (1, 'demo', 'Demo User', 'demo@example.com', 'demo');

INSERT INTO instance_type (id, title) VALUES
  (1, 'Aquaponics'),
  (2, 'Hydroponics'),
  (3, 'Greenhouse');

INSERT INTO instance (id, title, icon, id_user, type, code, monitored, water_tests, pump_on, light_on, fan_on, heater_on) VALUES
  (1, 'Basement aquaponics', 'fa fa-tint',      1, 1, '6f1c2a3e-8a4b-4c1d-9e2f-1a2b3c4d5e01', 0, 1, 1, 1, 0, 0),
  (2, 'Greenhouse',          'fa fa-leaf',      1, 3, '6f1c2a3e-8a4b-4c1d-9e2f-1a2b3c4d5e02', 0, 0, 0, 0, 1, 0),
  (3, 'Seedling shelf',      'fa fa-pagelines', 1, 2, '6f1c2a3e-8a4b-4c1d-9e2f-1a2b3c4d5e03', 0, 0, 1, 1, 0, 0),
  (4, 'Garage tilapia tank', 'fa fa-tint',      1, 1, '6f1c2a3e-8a4b-4c1d-9e2f-1a2b3c4d5e04', 0, 1, 0, 0, 0, 0);

-- Aliases match the CSS classes in assets/scss/main.scss (.icon-switch.heartbeat, ...)
-- and the units in assets/js/widgets/instances.js (temperature => °C, percentage => %).
INSERT INTO param_type (id, title, alias, data_type, options, value_options) VALUES
  (1, 'Heartbeat',     'heartbeat',   'boolean', '[]', '{}'),
  (2, 'On/Off status', 'statusOnOff', 'boolean', '[]', '{}'),
  (3, 'Pump status',   'pump-status', 'boolean', '[]', '{}'),
  (4, 'Fan status',    'fan-status',  'boolean', '[]', '{}'),
  (5, 'Temperature',   'temperature', 'float',   '[]', '{"minVal":-10,"maxVal":50,"step":0.1,"decimals":1}'),
  (6, 'Percentage',    'percentage',  'float',   '[]', '{"minVal":0,"maxVal":100,"step":1,"decimals":0}');

INSERT INTO param_group (id, id_instance, title, header) VALUES
  -- Basement aquaponics
  (1, 1, 'Status', 1), (2, 1, 'Air', 0), (3, 1, 'Water', 0), (4, 1, 'Light', 0),
  -- Greenhouse
  (5, 2, 'Status', 1), (6, 2, 'Air', 0), (7, 2, 'Soil', 0), (8, 2, 'Light', 0),
  -- Seedling shelf
  (9, 3, 'Status', 1), (10, 3, 'Air', 0), (11, 3, 'Water', 0),
  -- Garage tilapia tank (offline)
  (12, 4, 'Status', 1), (13, 4, 'Water', 0);

INSERT INTO param (id_group, id_type, title, alias, icon, options) VALUES
  -- Basement aquaponics
  (1, 1, 'Heartbeat',         'heartbeat',       'fa fa-heartbeat',            ''),
  (1, 2, 'Grow light',        'light',           'fa fa-lightbulb-o',          ''),
  (1, 3, 'Water pump',        'pump',            'fa fa-tint',                 ''),
  (1, 4, 'Fan',               'fan',             'fa fa-refresh',              ''),
  (1, 2, 'Tank heater',       'heater',          'fa fa-bolt',                 ''),
  (2, 5, 'Room temperature',  'roomTemperature', 'wi wi-thermometer',          ''),
  (2, 6, 'Humidity',          'humidity',        'wi wi-humidity',             ''),
  (3, 5, 'Tank temperature',  'tankTemperature', 'wi wi-thermometer',          ''),
  (3, 6, 'Water level',       'waterLevel',      'wi wi-flood',                ''),
  (4, 6, 'Sunlight',          'sunlight',        'wi wi-day-sunny',            ''),
  -- Greenhouse
  (5, 1, 'Heartbeat',         'heartbeat',       'fa fa-heartbeat',            ''),
  (5, 4, 'Vent fan',          'fan',             'fa fa-refresh',              ''),
  (5, 2, 'Heater',            'heater',          'fa fa-bolt',                 ''),
  (6, 5, 'Air temperature',   'roomTemperature', 'wi wi-thermometer',          ''),
  (6, 6, 'Humidity',          'humidity',        'wi wi-humidity',             ''),
  (7, 6, 'Soil moisture',     'soilMoisture',    'wi wi-humidity',             ''),
  (8, 6, 'Sunlight',          'sunlight',        'wi wi-day-sunny',            ''),
  -- Seedling shelf
  (9, 1, 'Heartbeat',         'heartbeat',       'fa fa-heartbeat',            ''),
  (9, 2, 'LED panel',         'light',           'fa fa-lightbulb-o',          ''),
  (9, 3, 'Nutrient pump',     'pump',            'fa fa-tint',                 ''),
  (10, 5, 'Room temperature', 'roomTemperature', 'wi wi-thermometer',          ''),
  (10, 6, 'Humidity',         'humidity',        'wi wi-humidity',             ''),
  (11, 5, 'Reservoir temp.',  'tankTemperature', 'wi wi-thermometer',          ''),
  -- Garage tilapia tank
  (12, 1, 'Heartbeat',        'heartbeat',       'fa fa-heartbeat',            ''),
  (12, 3, 'Water pump',       'pump',            'fa fa-tint',                 ''),
  (12, 2, 'Tank heater',      'heater',          'fa fa-bolt',                 ''),
  (13, 5, 'Tank temperature', 'tankTemperature', 'wi wi-thermometer',          '');

-- ---------------------------------------------------------------------------
-- Data simulator
-- ---------------------------------------------------------------------------

-- Which instances the simulator feeds. offline_minutes > 0: the instance stopped
-- talking that many minutes before the database was created.
CREATE TABLE `_simulator` (
  `id_instance`     int(11) NOT NULL,
  `offline_minutes` int(11) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id_instance`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

INSERT INTO `_simulator` (id_instance, offline_minutes) VALUES
  (1, 0), (2, 0), (3, 0), (4, 3 * 24 * 60 + 137);

DELIMITER //

-- Value of a param at a given time, as stored in data.data. NULL = no reading
-- (the water level sensor of instance 1 is "not installed", so its gauge shows N/A).
CREATE FUNCTION sim_value(p_alias VARCHAR(50), p_data_type VARCHAR(25), p_instance INT, p_ts DATETIME)
RETURNS VARCHAR(255) NOT DETERMINISTIC NO SQL
BEGIN
  DECLARE h DOUBLE;
  DECLARE wave DOUBLE;
  DECLARE v DOUBLE DEFAULT NULL;
  DECLARE b BOOLEAN DEFAULT FALSE;

  SET h = HOUR(p_ts) + MINUTE(p_ts) / 60;
  -- -1 around 3h, +1 around 15h
  SET wave = SIN((h - 9) / 24 * 2 * PI());

  CASE p_alias
    WHEN 'heartbeat'       THEN SET b = TRUE;
    WHEN 'light'           THEN SET b = (h >= 6 AND h < 20);
    WHEN 'pump'            THEN SET b = (MINUTE(p_ts) < 15 OR (MINUTE(p_ts) >= 30 AND MINUTE(p_ts) < 45));
    WHEN 'fan'             THEN SET b = (h >= 11 AND h < 17);
    WHEN 'heater'          THEN SET b = (h < 7 OR h >= 22);
    WHEN 'roomTemperature' THEN SET v = 20.5 + p_instance * 0.7 + 2.3 * wave + RAND() * 0.4;
    WHEN 'tankTemperature' THEN SET v = 24.4 + 0.7 * wave + RAND() * 0.2;
    WHEN 'humidity'        THEN SET v = 43 + p_instance - 6 * wave + RAND() * 2;
    WHEN 'soilMoisture'    THEN SET v = 36 - 4 * wave + RAND() * 1.5;
    WHEN 'sunlight'        THEN SET v = IF(h >= 6 AND h < 20, 47 * SIN((h - 6) / 14 * PI()) + RAND() * 2, 0);
    ELSE RETURN NULL;
  END CASE;

  IF p_data_type = 'boolean' THEN
    RETURN CONCAT('{"type":"boolean","value":', IF(b, 'true', 'false'), '}');
  END IF;
  RETURN CONCAT('{"type":"', p_data_type, '","value":', ROUND(v, 1), '}');
END//

-- One reading of every param of the online instances.
CREATE PROCEDURE sim_tick(p_ts DATETIME)
BEGIN
  INSERT INTO data (id, id_instance, id_param, datetime, data)
  SELECT UUID(), x.id_instance, x.id_param, p_ts, x.v FROM (
    SELECT pg.id_instance, p.id AS id_param, sim_value(p.alias, pt.data_type, pg.id_instance, p_ts) AS v
    FROM param p
    JOIN param_group pg ON pg.id = p.id_group
    JOIN param_type pt ON pt.id = p.id_type
    JOIN `_simulator` s ON s.id_instance = pg.id_instance AND s.offline_minutes = 0
  ) x
  WHERE x.v IS NOT NULL;

  UPDATE instance i JOIN `_simulator` s ON s.id_instance = i.id AND s.offline_minutes = 0
  SET i.last_communication = p_ts;
END//

DELIMITER ;


-- 7 days of history, one reading every 15 minutes, ending now (or when the
-- instance went offline). seq_0_to_671 comes from MariaDB's Sequence engine.
SET @base = CAST(DATE_FORMAT(NOW() - INTERVAL MOD(MINUTE(NOW()), 15) MINUTE, '%Y-%m-%d %H:%i:00') AS DATETIME);

INSERT INTO data (id, id_instance, id_param, datetime, data)
SELECT UUID(), x.id_instance, x.id_param, x.ts, x.v FROM (
  SELECT y.id_instance, y.id_param, y.ts, sim_value(y.alias, y.data_type, y.id_instance, y.ts) AS v
  FROM (
    SELECT pg.id_instance, p.id AS id_param, p.alias, pt.data_type,
           @base - INTERVAL (s.offline_minutes + n.seq * 15) MINUTE AS ts
    FROM param p
    JOIN param_group pg ON pg.id = p.id_group
    JOIN param_type pt ON pt.id = p.id_type
    JOIN `_simulator` s ON s.id_instance = pg.id_instance
    CROSS JOIN seq_0_to_671 n
  ) y
) x
WHERE x.v IS NOT NULL;

UPDATE instance i JOIN `_simulator` s ON s.id_instance = i.id
SET i.last_communication = NOW() - INTERVAL s.offline_minutes MINUTE;

-- Then one reading per minute while the database runs (needs --event-scheduler=ON).
CREATE EVENT sim_every_minute
  ON SCHEDULE EVERY 1 MINUTE STARTS NOW() + INTERVAL 5 SECOND
  DO CALL sim_tick(NOW());

CREATE EVENT sim_purge_daily
  ON SCHEDULE EVERY 1 DAY
  DO DELETE FROM data WHERE datetime < NOW() - INTERVAL 30 DAY;

-- ---------------------------------------------------------------------------
-- Logs ('info' = green check, anything else = red warning)
-- ---------------------------------------------------------------------------
INSERT INTO log (id_instance, datetime, type, message) VALUES
  (1, NOW() - INTERVAL 3 MINUTE,              'info',  'Pump cycle started (15 min)'),
  (1, NOW() - INTERVAL 2 HOUR - INTERVAL 12 MINUTE, 'info',  'Fan turned on: room temperature above 23.0 °C'),
  (1, NOW() - INTERVAL 9 HOUR - INTERVAL 4 MINUTE,  'info',  'Sunrise detected, grow light on'),
  (1, NOW() - INTERVAL 14 HOUR,               'info',  'Tank heater turned off'),
  (1, NOW() - INTERVAL 1 DAY - INTERVAL 3 HOUR, 'error', 'Water level sensor not responding'),
  (1, NOW() - INTERVAL 2 DAY,                 'info',  'Arduino restarted (firmware 1.4.2)'),
  (2, NOW() - INTERVAL 25 MINUTE,             'info',  'Vent fan turned on: air temperature above 25.0 °C'),
  (2, NOW() - INTERVAL 7 HOUR,                'info',  'Heater turned off'),
  (2, NOW() - INTERVAL 1 DAY - INTERVAL 6 HOUR, 'error', 'Humidity reading out of range (102 %), ignored'),
  (2, NOW() - INTERVAL 3 DAY,                 'info',  'Arduino restarted (firmware 1.4.2)'),
  (3, NOW() - INTERVAL 41 MINUTE,             'info',  'Nutrient pump cycle started'),
  (3, NOW() - INTERVAL 10 HOUR,               'info',  'LED panel on'),
  (4, NOW() - INTERVAL 3 DAY - INTERVAL 137 MINUTE, 'error', 'Network connection lost'),
  (4, NOW() - INTERVAL 3 DAY - INTERVAL 150 MINUTE, 'error', 'Tank temperature dropped below 22.0 °C'),
  (4, NOW() - INTERVAL 4 DAY,                 'info',  'Pump cycle started (15 min)');

-- ---------------------------------------------------------------------------
-- To-dos (checked when last_check is within the interval)
-- ---------------------------------------------------------------------------
INSERT INTO todo (id_instance, title, last_check, time_unit, interval_value) VALUES
  (1, 'Feed the fish',             NOW() - INTERVAL 2 HOUR,   'DAY',   1),
  (1, 'Test water (pH, NH3, NO2)', NOW() - INTERVAL 3 DAY,    'DAY',   7),
  (1, 'Clean the pump filter',     NOW() - INTERVAL 40 DAY,   'MONTH', 1),
  (1, 'Top up the sump',           NOW() - INTERVAL 5 DAY,    'DAY',   3),
  (2, 'Check drip irrigation',     NOW() - INTERVAL 1 DAY,    'DAY',   7),
  (2, 'Prune tomatoes',            NOW() - INTERVAL 12 DAY,   'DAY',   10),
  (3, 'Change nutrient solution',  NOW() - INTERVAL 4 DAY,    'DAY',   14),
  (3, 'Calibrate pH probe',        NOW() - INTERVAL 3 MONTH,  'MONTH', 2),
  (4, 'Check network cable',       '0000-00-00 00:00:00',     'DAY',   1);

INSERT INTO water_test (id, id_instance, datetime, ph, ammonia, nitrite, nitrate) VALUES
  (UUID(), 1, NOW() - INTERVAL 3 DAY,  7.0, 0.5, 0.2, 20.0),
  (UUID(), 1, NOW() - INTERVAL 10 DAY, 7.2, 0.8, 0.3, 25.0),
  (UUID(), 1, NOW() - INTERVAL 17 DAY, 6.8, 1.0, 0.5, 30.0),
  (UUID(), 4, NOW() - INTERVAL 5 DAY,  7.4, 1.5, 0.6, 40.0);
