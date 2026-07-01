<?php
namespace App\Models;

use Phalcon\Mvc\Model;

/**
 * Invoice Model
 */
class Invoice extends Model
{
    public $id;
    public $customer_id;
    public $invoice_number;
    public $date;
    public $due_date;
    public $status; // draft, sent, paid, overdue
    public $subtotal;
    public $tax_rate;
    public $tax_amount;
    public $total;
    public $notes;
    public $created_at;
    public $updated_at;

    public function initialize()
    {
        $this->setSource('invoices');
        
        // Belongs to a customer (like belongsTo in Eloquent)
        $this->belongsTo('customer_id', Customer::class, 'id', [
            'reusable' => true,
        ]);

        // Has many line items
        $this->hasMany('id', InvoiceItem::class, 'invoice_id', [
            'reusable' => true,
        ]);
    }

    public function beforeCreate()
    {
        $this->created_at = date('Y-m-d H:i:s');
        $this->updated_at = date('Y-m-d H:i:s');
        
        // Auto-generate invoice number
        if (empty($this->invoice_number)) {
            $this->invoice_number = 'INV-' . date('Ym') . '-' . str_pad(
                self::count() + 1, 4, '0', STR_PAD_LEFT
            );
        }
    }

    public function beforeUpdate()
    {
        $this->updated_at = date('Y-m-d H:i:s');
    }

    public function validation()
    {
        $validator = new \Phalcon\Validation\Validator\PresenceOf([
            'field' => 'customer_id',
            'message' => 'Customer is required',
        ]);
        $this->validate($validator);

        return $this->validationHasErrors() == false;
    }

    /**
     * Calculate totals from line items
     */
    public function calculateTotals()
    {
        $items = InvoiceItem::findByInvoiceId($this->id);
        $subtotal = 0;

        foreach ($items as $item) {
            $subtotal += $item->quantity * $item->unit_price;
        }

        $this->subtotal = $subtotal;
        $this->tax_amount = $subtotal * ($this->tax_rate / 100);
        $this->total = $subtotal + $this->tax_amount;
        $this->save();
    }
}
