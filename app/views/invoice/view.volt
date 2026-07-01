{% extends "layouts/main.volt" %}

{% block title %}Invoice {{ invoice.invoice_number }}{% endblock %}

{% block content %}
<div class="d-flex justify-content-between align-items-center mb-4">
    <h2><i class="bi bi-receipt"></i> {{ invoice.invoice_number }}</h2>
    <div>
        <a href="/invoices/edit/{{ invoice.id }}" class="btn btn-primary">
            <i class="bi bi-pencil"></i> Edit
        </a>
        <a href="/invoices" class="btn btn-secondary">
            <i class="bi bi-arrow-left"></i> Back
        </a>
    </div>
</div>

<div class="row">
    <div class="col-md-6">
        <div class="card mb-4">
            <div class="card-header"><h5 class="mb-0">Invoice Details</h5></div>
            <div class="card-body">
                <table class="table table-borderless mb-0">
                    <tr><td><strong>Status:</strong></td><td>
                        {% if invoice.status == 'paid' %}
                            <span class="badge bg-success">Paid</span>
                        {% elseif invoice.status == 'sent' %}
                            <span class="badge bg-primary">Sent</span>
                        {% elseif invoice.status == 'overdue' %}
                            <span class="badge bg-danger">Overdue</span>
                        {% else %}
                            <span class="badge bg-secondary">Draft</span>
                        {% endif %}
                    </td></tr>
                    <tr><td><strong>Customer:</strong></td><td>{{ customer.name }}</td></tr>
                    <tr><td><strong>Email:</strong></td><td>{{ customer.email }}</td></tr>
                    <tr><td><strong>Phone:</strong></td><td>{{ customer.phone }}</td></tr>
                    <tr><td><strong>Invoice Date:</strong></td><td>{{ invoice.date }}</td></tr>
                    <tr><td><strong>Due Date:</strong></td><td>{{ invoice.due_date }}</td></tr>
                    {% if invoice.notes %}
                    <tr><td><strong>Notes:</strong></td><td>{{ invoice.notes }}</td></tr>
                    {% endif %}
                </table>
            </div>
        </div>
    </div>

    <div class="col-md-6">
        <div class="card mb-4">
            <div class="card-header"><h5 class="mb-0">Line Items</h5></div>
            <div class="card-body">
                <table class="table">
                    <thead>
                        <tr>
                            <th>Description</th>
                            <th class="text-center">Qty</th>
                            <th class="text-end">Price</th>
                            <th class="text-end">Total</th>
                        </tr>
                    </thead>
                    <tbody>
                        {% for item in items %}
                        <tr>
                            <td>{{ item.description }}</td>
                            <td class="text-center">{{ item.quantity }}</td>
                            <td class="text-end">${{ item.unit_price|number_format(2) }}</td>
                            <td class="text-end">${{ item.total|number_format(2) }}</td>
                        </tr>
                        {% endfor %}
                    </tbody>
                    <tfoot>
                        <tr>
                            <td colspan="3" class="text-end"><strong>Subtotal:</strong></td>
                            <td class="text-end">${{ invoice.subtotal|number_format(2) }}</td>
                        </tr>
                        <tr>
                            <td colspan="3" class="text-end"><strong>Tax ({{ invoice.tax_rate }}%):</strong></td>
                            <td class="text-end">${{ invoice.tax_amount|number_format(2) }}</td>
                        </tr>
                        <tr class="table-primary">
                            <td colspan="3" class="text-end"><strong>Total:</strong></td>
                            <td class="text-end"><strong>${{ invoice.total|number_format(2) }}</strong></td>
                        </tr>
                    </tfoot>
                </table>
            </div>
        </div>
    </div>
</div>
{% endblock %}
