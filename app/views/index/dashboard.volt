{% extends "layouts/main.volt" %}

{% block title %}Dashboard{% endblock %}

{% block content %}
<h2 class="mb-4"><i class="bi bi-speedometer2"></i> Dashboard</h2>

<!-- Stats Cards -->
<div class="row mb-4">
    <div class="col-md-3">
        <div class="stat-card primary">
            <h6 class="text-muted">Total Customers</h6>
            <h2>{{ totalCustomers }}</h2>
        </div>
    </div>
    <div class="col-md-3">
        <div class="stat-card success">
            <h6 class="text-muted">Total Revenue</h6>
            <h2>${{ totalRevenue|number_format(2) }}</h2>
        </div>
    </div>
    <div class="col-md-3">
        <div class="stat-card warning">
            <h6 class="text-muted">Paid Invoices</h6>
            <h2>{{ paidInvoices }}</h2>
        </div>
    </div>
    <div class="col-md-3">
        <div class="stat-card info">
            <h6 class="text-muted">Pending Invoices</h6>
            <h2>{{ pendingInvoices }}</h2>
        </div>
    </div>
</div>

<!-- Recent Invoices -->
<div class="card">
    <div class="card-header d-flex justify-content-between">
        <h5 class="mb-0">Recent Invoices</h5>
        <a href="/invoices/create" class="btn btn-primary btn-sm">
            <i class="bi bi-plus"></i> New Invoice
        </a>
    </div>
    <div class="card-body">
        {% if recentInvoices|length > 0 %}
        <table class="table table-hover">
            <thead>
                <tr>
                    <th>Invoice #</th>
                    <th>Customer</th>
                    <th>Date</th>
                    <th>Amount</th>
                    <th>Status</th>
                </tr>
            </thead>
            <tbody>
                {% for invoice in recentInvoices %}
                <tr>
                    <td><a href="/invoices/view/{{ invoice.id }}">{{ invoice.invoice_number }}</a></td>
                    <td>{{ invoice.customer.name }}</td>
                    <td>{{ invoice.date }}</td>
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
                </tr>
                {% endfor %}
            </tbody>
        </table>
        {% else %}
        <p class="text-muted text-center py-4">No invoices yet. <a href="/invoices/create">Create your first invoice</a></p>
        {% endif %}
    </div>
</div>
{% endblock %}
