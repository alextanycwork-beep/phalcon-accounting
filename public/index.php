<?php
use Phalcon\Di\FactoryDefault;
use Phalcon\Mvc\Application;

error_reporting(E_ALL);
ini_set('display_errors', 1);

$config = include __DIR__ . '/../app/config/config.php';

$di = new FactoryDefault();
include __DIR__ . '/../app/config/services.php';
include __DIR__ . '/../app/config/routes.php';

$application = new Application($di);

try {
    echo $application->handle()->getContent();
} catch (Exception $e) {
    echo "Exception: " . $e->getMessage();
}
