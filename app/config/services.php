<?php
/**
 * Services - Like Laravel ServiceProviders
 * Phalcon uses a DI Container for managing dependencies
 */

use Phalcon\Db\Adapter\Pdo\Mysql as DbAdapter;
use Phalcon\Mvc\View;
use Phalcon\Mvc\Url as UrlResolver;
use Phalcon\Mvc\View\Engine\Volt as VoltEngine;

/**
 * Database connection
 * Config values now come from .env via config.php
 */
$di->set('db', function () use ($config) {
    return new DbAdapter([
        'host'     => $config->database->host,
        'username' => $config->database->username,
        'password' => $config->database->password,
        'dbname'   => $config->database->dbname,
        'charset'  => $config->database->charset,
    ]);
});

/**
 * Volt template engine (like Blade)
 */
$di->set('voltService', function ($view) use ($config) {
    $volt = new VoltEngine($view, $this);
    $volt->setOptions([
        'compiledPath' => __DIR__ . '/../../storage/cache/volt/',
        'compiledSeparator' => '_',
    ]);
    return $volt;
});

/**
 * View configuration
 */
$di->set('view', function () use ($config) {
    $view = new View();
    $view->setViewsDir($config->application->viewsDir);
    $view->registerEngines([
        '.volt' => 'voltService'
    ]);
    return $view;
});

/**
 * URL resolver
 */
$di->set('url', function () use ($config) {
    $url = new UrlResolver();
    $url->setBaseUri($config->application->baseUri);
    return $url;
});

/**
 * Flash messages (like Laravel's session flash)
 */
$di->set('flash', function () {
    return new \Phalcon\Flash\Session();
});

/**
 * Session
 */
$di->set('session', function () {
    $session = new \Phalcon\Session\Manager();
    $session->start();
    return $session;
});
