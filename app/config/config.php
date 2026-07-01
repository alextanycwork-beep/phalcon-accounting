<?php
use Phalcon\Config;

$config = new Config([
    'database' => [
        'adapter'  => 'Mysql',
        'host'     => 'localhost',
        'username' => 'root',
        'password' => '',
        'dbname'   => 'phalcon_accounting',
        'charset'  => 'utf8mb4',
    ],
    'application' => [
        'controllersDir' => __DIR__ . '/../controllers/',
        'modelsDir'      => __DIR__ . '/../models/',
        'viewsDir'       => __DIR__ . '/../views/',
        'libraryDir'     => __DIR__ . '/../library/',
        'baseUri'        => '/',
    ],
]);

return $config;
