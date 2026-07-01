<?php
namespace App\Models;

use Phalcon\Mvc\Model;

/**
 * Invoice Line Item
 */
class InvoiceItem extends Model
{
    public $id;
    public $invoice_id;
    public $description;
    public $quantity;
    public $unit_price;
    public $total;

    public function initialize()
    {
        $this->setSource('invoice_items');
        
        // Belongs to invoice
        $this->belongsTo('invoice_id', Invoice::class, 'id');
    }

    public function beforeSave()
    {
        $this->total = $this->quantity * $this->unit_price;
    }

    public function validation()
    {
        $validator = new \Phalcon\Validation\Validator\PresenceOf([
            'field' => 'description',
            'message' => 'Description is required',
        ]);
        $this->validate($validator);

        $numericValidator = new \Phalcon\Validation\Validator\Numericality([
            'field' => 'quantity',
            'message' => 'Quantity must be a number',
        ]);
        $this->validate($numericValidator);

        return $this->validationHasErrors() == false;
    }
}
