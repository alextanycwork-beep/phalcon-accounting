{% extends "layouts/main.volt" %}

{% block title %}Customers{% endblock %}

{% block content %}
<div class="d-flex justify-content-between align-items-center mb-4">
    <h2><i class="bi bi-people"></i> Customers</h2>
    <a href="/customers/create" class="btn btn-primary">
        <i class="bi bi-plus"></i> Add Customer
    </a>
</div>

{% if customers|length > 0 %}
<table class="table table-hover bg-white rounded">
    <thead class="table-light">
        <tr>
            <th>Name</th>
            <th>Email</th>
            <th>Phone</th>
            <th>Actions</th>
        </tr>
    </thead>
    <tbody>
        {% for customer in customers %}
        <tr>
            <td><strong>{{ customer.name }}</strong></td>
            <td>{{ customer.email }}</td>
            <td>{{ customer.phone }}</td>
            <td>
                <a href="/customers/edit/{{ customer.id }}" class="btn btn-sm btn-outline-primary">
                    <i class="bi bi-pencil"></i>
                </a>
                <a href="/customers/delete/{{ customer.id }}" class="btn btn-sm btn-outline-danger"
                   onclick="return confirm('Delete this customer?')">
                    <i class="bi bi-trash"></i>
                </a>
            </td>
        </tr>
        {% endfor %}
    </tbody>
</table>
{% else %}
<div class="text-center py-5">
    <i class="bi bi-people display-1 text-muted"></i>
    <p class="text-muted mt-3">No customers yet</p>
    <a href="/customers/create" class="btn btn-primary">Add Your First Customer</a>
</div>
{% endif %}
{% endblock %}
