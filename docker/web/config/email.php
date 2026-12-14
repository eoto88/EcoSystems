<?php defined('SYSPATH') OR die('No direct access allowed.');

// No mail is sent in the Docker demo.
return array(
    Kohana::DEVELOPMENT => array('default' => array('driver' => 'native')),
    Kohana::PRODUCTION  => array('default' => array('driver' => 'native')),
);
