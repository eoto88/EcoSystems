<?php defined('SYSPATH') OR die('No direct access allowed.');

return array(
    'base_url'     => getenv('APP_BASE_URL') ?: 'http://localhost:8080/',
    'admin_email'  => 'demo@example.com',
    'sender_email' => 'demo@example.com',
    'time_units'   => array(
        1 => 'DAY',
        2 => 'MONTH'
    )
);
