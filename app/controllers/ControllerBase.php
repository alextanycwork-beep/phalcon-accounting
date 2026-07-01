<?php
namespace App\Controllers;

use Phalcon\Mvc\Controller;

/**
 * Base Controller - All controllers extend this
 * Like Laravel's base Controller
 */
class ControllerBase extends Controller
{
    protected function initialize()
    {
        // Shared logic for all controllers
        $this->view->setVar('appName', 'Phalcon Accounting');
    }

    /**
     * Show success message
     */
    protected function flashSuccess(string $message)
    {
        $this->flash->success($message);
    }

    /**
     * Show error message
     */
    protected function flashError(string $message)
    {
        $this->flash->error($message);
    }

    /**
     * JSON response
     */
    protected function jsonResponse(array $data, int $statusCode = 200)
    {
        $this->response->setStatusCode($statusCode);
        $this->response->setJsonContent($data);
        return $this->response;
    }
}
