<?php
namespace App\Controllers;

use App\Models\Invoice;
use App\Models\InvoiceItem;
use App\Models\Customer;

/**
 * Invoice Controller
 */
class InvoiceController extends ControllerBase
{
    /**
     * List all invoices
     */
    public function indexAction()
    {
        $invoices = Invoice::find([
            'order' => 'created_at DESC',
        ]);

        $this->view->invoices = $invoices;
    }

    /**
     * Show create form
     */
    public function createAction()
    {
        // Get all customers for dropdown
        $this->view->customers = Customer::find(['order' => 'name ASC']);
        $this->view->invoice = new Invoice();
    }

    /**
     * Store new invoice
     */
    public function saveAction()
    {
        $invoice = new Invoice();

        $invoice->customer_id = $this->request->getPost('customer_id');
        $invoice->date = $this->request->getPost('date');
        $invoice->due_date = $this->request->getPost('due_date');
        $invoice->status = $this->request->getPost('status') ?: 'draft';
        $invoice->tax_rate = $this->request->getPost('tax_rate') ?: 0;
        $invoice->notes = $this->request->getPost('notes');

        if ($invoice->save()) {
            // Process line items
            $descriptions = $this->request->getPost('item_description', null, []);
            $quantities = $this->request->getPost('item_quantity', null, []);
            $prices = $this->request->getPost('item_price', null, []);

            if (is_array($descriptions)) {
                for ($i = 0; $i < count($descriptions); $i++) {
                    if (!empty($descriptions[$i])) {
                        $item = new InvoiceItem();
                        $item->invoice_id = $invoice->id;
                        $item->description = $descriptions[$i];
                        $item->quantity = $quantities[$i] ?? 1;
                        $item->unit_price = $prices[$i] ?? 0;
                        $item->save();
                    }
                }
            }

            // Calculate totals
            $invoice->calculateTotals();

            $this->flashSuccess('Invoice created successfully!');
            return $this->response->redirect('/invoices');
        }

        $this->flashError('Failed to create invoice');
        return $this->response->redirect('/invoices/create');
    }

    /**
     * View invoice details
     */
    public function viewAction($id)
    {
        $invoice = Invoice::findFirst($id);

        if (!$invoice) {
            $this->flashError('Invoice not found');
            return $this->response->redirect('/invoices');
        }

        $this->view->invoice = $invoice;
        $this->view->items = InvoiceItem::findByInvoiceId($id);
        $this->view->customer = Customer::findFirst($invoice->customer_id);
    }

    /**
     * Show edit form
     */
    public function editAction($id)
    {
        $invoice = Invoice::findFirst($id);

        if (!$invoice) {
            $this->flashError('Invoice not found');
            return $this->response->redirect('/invoices');
        }

        $this->view->invoice = $invoice;
        $this->view->items = InvoiceItem::findByInvoiceId($id);
        $this->view->customers = Customer::find(['order' => 'name ASC']);
    }

    /**
     * Update invoice
     */
    public function updateAction($id)
    {
        $invoice = Invoice::findFirst($id);

        if (!$invoice) {
            $this->flashError('Invoice not found');
            return $this->response->redirect('/invoices');
        }

        $invoice->customer_id = $this->request->getPost('customer_id');
        $invoice->date = $this->request->getPost('date');
        $invoice->due_date = $this->request->getPost('due_date');
        $invoice->status = $this->request->getPost('status');
        $invoice->tax_rate = $this->request->getPost('tax_rate');
        $invoice->notes = $this->request->getPost('notes');

        if ($invoice->save()) {
            // Delete old items and re-create
            InvoiceItem::query()
                ->where("invoice_id = :id:")
                ->bind(['id' => $id])
                ->execute();

            $descriptions = $this->request->getPost('item_description', null, []);
            $quantities = $this->request->getPost('item_quantity', null, []);
            $prices = $this->request->getPost('item_price', null, []);

            if (is_array($descriptions)) {
                for ($i = 0; $i < count($descriptions); $i++) {
                    if (!empty($descriptions[$i])) {
                        $item = new InvoiceItem();
                        $item->invoice_id = $invoice->id;
                        $item->description = $descriptions[$i];
                        $item->quantity = $quantities[$i] ?? 1;
                        $item->unit_price = $prices[$i] ?? 0;
                        $item->save();
                    }
                }
            }

            $invoice->calculateTotals();

            $this->flashSuccess('Invoice updated successfully!');
            return $this->response->redirect('/invoices');
        }

        $this->flashError('Failed to update invoice');
        return $this->response->redirect("/invoices/edit/{$id}");
    }

    /**
     * Delete invoice
     */
    public function deleteAction($id)
    {
        $invoice = Invoice::findFirst($id);

        if ($invoice) {
            // Delete items first
            InvoiceItem::query()
                ->where("invoice_id = :id:")
                ->bind(['id' => $id])
                ->execute();

            if ($invoice->delete()) {
                $this->flashSuccess('Invoice deleted successfully!');
            } else {
                $this->flashError('Failed to delete invoice');
            }
        } else {
            $this->flashError('Invoice not found');
        }

        return $this->response->redirect('/invoices');
    }
}
