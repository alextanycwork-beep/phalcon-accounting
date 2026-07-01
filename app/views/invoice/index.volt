{% extends "layouts/main.volt" %}

{% block title %}Invoices{% endblock %}

{% block content %}
<div class="d-flex justify-content-between align-items-center mb-4">
    <h2><i class="bi bi-receipt"></i> Invoices</h2>
    <a href="/invoices/create" class="btn btn-primary">
        <i class="bi bi-plus"></i> Create Invoice
    </a>
</div>

{% if invoices|length > 0 %}
<table class="table table-hover bg-white rounded">
    <thead class="table-light">
        <tr>
            <th>Invoice #</th>
            <th>Customer</th>
            <th>Date</th>
            <th>Due Date</th>
            <th>Amount</th>
            <th>Status</th>
            <th>Actions</th>
        </tr>
    </thead>
    <tbody>
        {% for invoice in invoices %}
        <tr>
            <td><strong>{{ invoice.invoice_number }}</strong></td>
            <td>{{ invoice.customer.name }}</td>
            <td>{{ invoice.date }}</td>
            <td>{{ invoice.due_date }}</td>
            <td>${{ invoice.total|number_format(2) }}</td>
            <td>
                {% if invoice.status == 'paid' %}
                    <span class="badge bg-success">Paid</span>
                {% elseif invoice.status == 'sent' %}
                    <span class="badge bg-primary">Sent</span>
                {% elseif invoice.status == 'overdue' %}
                    <span class="badge bg-danger">Overdue</span>
                {% else %}
                    <span class="badge bg-secondary">Draft</span>
                {% endif %}
            </td>
            <td>
                <a href="/invoices/view/{{ invoice.id }}" class="btn btn-sm btn-outline-info">
                    <i class="bi bi-eye"></i>
                </a>
                <a href="/invoices/edit/{{ invoice.id }}" class="btn btn-sm btn-outline-primary">
                    <i class="bi bi-pencil"></i>
                </a>
                <a href="/invoices/delete/{{ invoice.id }}" class="btn btn-sm btn-outline-danger"
                   onclick="return confirm('Delete this invoice?')">
                    <i class="bi bi-trash"></i>
                </a>
            </td>
        </tr>
        {% endfor %}
    </tbody>
</table>
{% else %}
<div class="text-center py-5">
    <i class="bi bi-receipt display-1 text-muted"></i>
    <p class="text-muted mt-3">No invoices yet</p>
    <a href="/invoices/create" class="btn btn-primary">Create Your First Invoice</a>
</div>
{% endif %}
{% endblock %}
