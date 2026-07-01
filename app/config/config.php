<?php
use Phalcon\Config;
use Phalcon\Environment\Environment;
use Phalcon\Environment\Adapter\Dotenv as DotenvAdapter;

/**
 * Load .env file (like Laravel's vlucas/phpdotenv)
 */
$env = new Environment(new DotenvAdapter([
    'path' => __DIR__ . '/../../',
]));
$env->load();

/**
 * Application Config
 * Reads from .env file — never hardcode credentials!
 */
$config = new Config([
    'database' => [
        'adapter'  => getenv('DB_ADAPTER') ?: 'Mysql',
        'host'     => getenv('DB_HOST') ?: 'localhost',
        'username' => getenv('DB_USERNAME') ?: 'root',
        'password' => getenv('DB_PASSWORD') ?: '',
        'dbname'   => getenv('DB_DBNAME') ?: 'phalcon_accounting',
        'charset'  => getenv('DB_CHARSET') ?: 'utf8mb4',
    ],
    'application' => [
        'name'          => getenv('APP_NAME') ?: 'Phalcon Accounting',
        'env'           => getenv('APP_ENV') ?: 'production',
        'debug'         => filter_var(getenv('APP_DEBUG') ?: false, FILTER_VALIDATE_BOOLEAN),
        'url'           => getenv('APP_URL') ?: 'http://localhost:8000',
        'controllersDir' => __DIR__ . '/../controllers/',
        'modelsDir'      => __DIR__ . '/../models/',
        'viewsDir'       => __DIR__ . '/../views/',
        'libraryDir'     => __DIR__ . '/../library/',
        'baseUri'        => '/',
    ],
]);

return $config;
