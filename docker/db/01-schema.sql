-- EcoSystems schema, rebuilt from the queries in application/classes/Model/*.php.
-- project_files/ecosystems.sql (Nov 2016) predates the param / param_group / param_type
-- model, so it can't be used as is.

SET NAMES utf8mb4;

CREATE TABLE `user` (
  `id_user`  int(11)      NOT NULL AUTO_INCREMENT,
  `username` varchar(25)  NOT NULL,
  `name`     varchar(50)  NOT NULL,
  `email`    varchar(50)  NOT NULL,
  `password` varchar(255) NOT NULL,
  PRIMARY KEY (`id_user`),
  UNIQUE KEY `username` (`username`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

CREATE TABLE `instance_type` (
  `id`    int(11)      NOT NULL AUTO_INCREMENT,
  `title` varchar(100) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

CREATE TABLE `instance` (
  `id`                 int(11)     NOT NULL AUTO_INCREMENT,
  `title`              varchar(25) NOT NULL,
  `icon`               varchar(50) NOT NULL DEFAULT '',
  `id_user`            int(11)     NOT NULL,
  `type`               int(11)     NOT NULL,
  `code`               varchar(36) NOT NULL,
  `last_communication` datetime    NULL DEFAULT NULL,
  `monitored`          tinyint(1)  NOT NULL DEFAULT 0,
  `water_tests`        tinyint(1)  NOT NULL DEFAULT 0,
  `pump_on`            tinyint(1)  NOT NULL DEFAULT 0,
  `light_on`           tinyint(1)  NOT NULL DEFAULT 0,
  `fan_on`             tinyint(1)  NOT NULL DEFAULT 0,
  `heater_on`          tinyint(1)  NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`),
  UNIQUE KEY `code` (`code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- alias is used as a CSS class by assets/js/widgets/instances.js
-- options: JSON array of field configs (cmp/field/JsonFields.js)
-- value_options: JSON object {minVal, maxVal, step, decimals} (widgets/FormData.js)
CREATE TABLE `param_type` (
  `id`            int(11)      NOT NULL AUTO_INCREMENT,
  `title`         varchar(100) NOT NULL,
  `alias`         varchar(50)  NOT NULL,
  `data_type`     varchar(25)  NOT NULL,
  `options`       text         NOT NULL,
  `value_options` text         NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- header = 1: the group shown as on/off switches in the instance header
CREATE TABLE `param_group` (
  `id`          int(11)      NOT NULL AUTO_INCREMENT,
  `id_instance` int(11)      NOT NULL,
  `title`       varchar(100) NOT NULL,
  `header`      tinyint(1)   NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`),
  KEY `id_instance` (`id_instance`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

CREATE TABLE `param` (
  `id`       int(11)      NOT NULL AUTO_INCREMENT,
  `id_group` int(11)      NOT NULL,
  `id_type`  int(11)      NOT NULL,
  `title`    varchar(100) NOT NULL,
  `alias`    varchar(50)  NOT NULL,
  `icon`     varchar(50)  NOT NULL DEFAULT '',
  `options`  text         NOT NULL,
  PRIMARY KEY (`id`),
  KEY `id_group` (`id_group`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- data: JSON string, e.g. {"type":"float","value":22.5} (Model_Data::insertParamsData)
CREATE TABLE `data` (
  `id`          char(36)     NOT NULL,
  `id_instance` int(11)      NOT NULL,
  `id_param`    int(11)      NOT NULL,
  `timestamp`   timestamp    NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `datetime`    datetime     NULL DEFAULT NULL,
  `data`        varchar(255) NOT NULL DEFAULT '',
  PRIMARY KEY (`id`),
  KEY `param_datetime` (`id_param`, `datetime`),
  KEY `instance_timestamp` (`id_instance`, `timestamp`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

CREATE TABLE `log` (
  `id`          int(11)      NOT NULL AUTO_INCREMENT,
  `id_instance` int(11)      NOT NULL,
  `datetime`    datetime     NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `type`        varchar(100) NOT NULL,
  `message`     varchar(350) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `id_instance` (`id_instance`, `datetime`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

CREATE TABLE `todo` (
  `id`             int(11)     NOT NULL AUTO_INCREMENT,
  `id_instance`    int(11)     NOT NULL,
  `title`          varchar(50) NOT NULL,
  `last_check`     datetime    NOT NULL DEFAULT '0000-00-00 00:00:00',
  `time_unit`      varchar(25) NOT NULL,
  `interval_value` int(11)     NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

CREATE TABLE `water_test` (
  `id`          char(36)   NOT NULL,
  `id_instance` int(11)    NOT NULL,
  `datetime`    datetime   NOT NULL,
  `ph`          float(3,1) DEFAULT NULL,
  `ammonia`     float(3,1) DEFAULT NULL,
  `nitrite`     float(3,1) DEFAULT NULL,
  `nitrate`     float(4,1) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;
