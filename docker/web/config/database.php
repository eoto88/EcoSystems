<?php defined('SYSPATH') OR die('No direct access allowed.');

return array(
    'default' => array(
        'type'       => 'MySQL',
        'connection' => array(
            'hostname'   => getenv('DB_HOST') ?: 'db',
            'username'   => getenv('DB_USER') ?: 'ecosystems',
            'password'   => getenv('DB_PASSWORD') ?: 'ecosystems',
            'persistent' => FALSE,
            'database'   => getenv('DB_NAME') ?: 'ecosystems',
        ),
        'table_prefix' => '',
        'charset'      => 'utf8',
        'caching'      => FALSE,
        'profiling'    => FALSE,
    ),
);
