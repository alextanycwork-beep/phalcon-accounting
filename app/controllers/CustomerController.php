<?php
namespace App\Controllers;

use App\Models\Customer;

/**
 * Customer Controller - CRUD operations
 */
class CustomerController extends ControllerBase
{
    /**
     * List all customers
     * GET /customers
     */
    public function indexAction()
    {
        // Like: Customer::paginate(20)
        $customers = Customer::find([
            'order' => 'name ASC',
        ]);

        $this->view->customers = $customers;
    }

    /**
     * Show create form
     * GET /customers/create
     */
    public function createAction()
    {
        // Just show the form
    }

    /**
     * Store new customer
     * POST /customers/create
     */
    public function saveAction()
    {
        $customer = new Customer();
        
        $customer->name = $this->request->getPost('name');
        $customer->email = $this->request->getPost('email');
        $customer->phone = $this->request->getPost('phone');
        $customer->address = $this->request->getPost('address');

        if ($customer->save()) {
            $this->flashSuccess('Customer created successfully!');
            return $this->response->redirect('/customers');
        }

        // Validation failed
        $this->flashError('Failed to create customer. Please check errors.');
        foreach ($customer->getMessages() as $message) {
            $this->flashError($message);
        }

        return $this->response->redirect('/customers/create');
    }

    /**
     * Show edit form
     * GET /customers/edit/{id}
     */
    public function editAction($id)
    {
        $customer = Customer::findFirst($id);

        if (!$customer) {
            $this->flashError('Customer not found');
            return $this->response->redirect('/customers');
        }

        $this->view->customer = $customer;
    }

    /**
     * Update customer
     * POST /customers/edit/{id}
     */
    public function updateAction($id)
    {
        $customer = Customer::findFirst($id);

        if (!$customer) {
            $this->flashError('Customer not found');
            return $this->response->redirect('/customers');
        }

        $customer->name = $this->request->getPost('name');
        $customer->email = $this->request->getPost('email');
        $customer->phone = $this->request->getPost('phone');
        $customer->address = $this->request->getPost('address');

        if ($customer->save()) {
            $this->flashSuccess('Customer updated successfully!');
            return $this->response->redirect('/customers');
        }

        $this->flashError('Failed to update customer');
        return $this->response->redirect("/customers/edit/{$id}");
    }

    /**
     * Delete customer
     * GET /customers/delete/{id}
     */
    public function deleteAction($id)
    {
        $customer = Customer::findFirst($id);

        if ($customer && $customer->delete()) {
            $this->flashSuccess('Customer deleted successfully!');
        } else {
            $this->flashError('Failed to delete customer');
        }

        return $this->response->redirect('/customers');
    }
}
