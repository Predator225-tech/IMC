<?php

use CodeIgniter\Router\RouteCollection;

/**
 * @var RouteCollection $routes
 */
$routes->get('/', 'UserController::index');
$routes->post('/register', 'UserController::register');
$routes->get('/health_form', 'ObjectifController::index');
$routes->post('/save_details', 'ProfilController::save');
