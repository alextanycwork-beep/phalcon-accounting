<?php
use Phalcon\Mvc\Router;

$router = new Router();

$router->add('/', [
    'controller' => 'index',
    'action'     => 'index',
]);

$router->add('/dashboard', [
    'controller' => 'index',
    'action'     => 'dashboard',
]);

$router->add('/customers', [
    'controller' => 'customer',
    'action'     => 'index',
]);
$router->add('/customers/create', [
    'controller' => 'customer',
    'action'     => 'create',
]);
$router->add('/customers/edit/{id}', [
    'controller' => 'customer',
    'action'     => 'edit',
]);
$router->add('/customers/delete/{id}', [
    'controller' => 'customer',
    'action'     => 'delete',
]);

$router->add('/invoices', [
    'controller' => 'invoice',
    'action'     => 'index',
]);
$router->add('/invoices/create', [
    'controller' => 'invoice',
    'action'     => 'create',
]);
$router->add('/invoices/view/{id}', [
    'controller' => 'invoice',
    'action'     => 'view',
]);
$router->add('/invoices/edit/{id}', [
    'controller' => 'invoice',
    'action'     => 'edit',
]);
$router->add('/invoices/delete/{id}', [
    'controller' => 'invoice',
    'action'     => 'delete',
]);

$router->notFound([
    'controller' => 'index',
    'action'     => 'error404',
]);

$router->handle();
