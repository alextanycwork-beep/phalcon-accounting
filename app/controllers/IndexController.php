<?php
namespace App\Controllers;

use App\Models\Customer;
use App\Models\Invoice;

/**
 * Index Controller - Dashboard
 */
class IndexController extends ControllerBase
{
    public function indexAction()
    {
        // Redirect to dashboard
        $this->response->redirect('/dashboard');
    }

    public function dashboardAction()
    {
        // Get summary stats (like Eloquent queries in Laravel)
        $totalCustomers = Customer::count();
        $totalInvoices = Invoice::count();
        $totalRevenue = Invoice::sum('total');
        $paidInvoices = Invoice::count("status = 'paid'");
        $pendingInvoices = Invoice::count("status != 'paid'");

        // Recent invoices
        $recentInvoices = Invoice::find([
            'order' => 'created_at DESC',
            'limit' => 5,
        ]);

        // Pass data to view
        $this->view->totalCustomers = $totalCustomers;
        $this->view->totalInvoices = $totalInvoices;
        $this->view->totalRevenue = $totalRevenue ?: 0;
        $this->view->paidInvoices = $paidInvoices;
        $this->view->pendingInvoices = $pendingInvoices;
        $this->view->recentInvoices = $recentInvoices;
    }

    public function error404Action()
    {
        $this->response->setStatusCode(404);
        $this->view->pick('error/404');
    }
}
