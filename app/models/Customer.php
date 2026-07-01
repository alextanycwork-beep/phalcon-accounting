<?php
namespace App\Models;

use Phalcon\Mvc\Model;

/**
 * Customer Model
 * Like Eloquent: $customer = Customer::findFirst(1);
 */
class Customer extends Model
{
    public $id;
    public $name;
    public $email;
    public $phone;
    public $address;
    public $created_at;
    public $updated_at;

    public function initialize()
    {
        $this->setSource('customers');
        
        // Has many invoices (like hasMany in Eloquent)
        $this->hasMany('id', Invoice::class, 'customer_id', [
            'reusable' => true,
        ]);
    }

    public function beforeCreate()
    {
        $this->created_at = date('Y-m-d H:i:s');
        $this->updated_at = date('Y-m-d H:i:s');
    }

    public function beforeUpdate()
    {
        $this->updated_at = date('Y-m-d H:i:s');
    }

    public function validation()
    {
        $validator = new \Phalcon\Validation\Validator\PresenceOf([
            'field' => 'name',
            'message' => 'Customer name is required',
        ]);
        $this->validate($validator);

        $emailValidator = new \Phalcon\Validation\Validator\Email([
            'field' => 'email',
            'message' => 'Invalid email format',
        ]);
        $this->validate($emailValidator);

        return $this->validationHasErrors() == false;
    }
}
