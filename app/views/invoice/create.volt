{% extends "layouts/main.volt" %}

{% block title %}Create Invoice{% endblock %}

{% block content %}
<h2 class="mb-4"><i class="bi bi-receipt"></i> Create Invoice</h2>

<form method="POST" action="/invoices/create">
    <div class="row">
        <!-- Invoice Details -->
        <div class="col-md-6">
            <div class="card mb-4">
                <div class="card-header"><h5 class="mb-0">Invoice Details</h5></div>
                <div class="card-body">
                    <div class="mb-3">
                        <label class="form-label">Customer *</label>
                        <select name="customer_id" class="form-select" required>
                            <option value="">Select Customer</option>
                            {% for customer in customers %}
                            <option value="{{ customer.id }}">{{ customer.name }}</option>
                            {% endfor %}
                        </select>
                    </div>
                    <div class="row">
                        <div class="col-6 mb-3">
                            <label class="form-label">Invoice Date</label>
                            <input type="date" name="date" class="form-control" 
                                   value="{{ date('Y-m-d') }}">
                        </div>
                        <div class="col-6 mb-3">
                            <label class="form-label">Due Date</label>
                            <input type="date" name="due_date" class="form-control"
                                   value="{{ date('Y-m-d', strtotime('+30 days')) }}">
                        </div>
                    </div>
                    <div class="row">
                        <div class="col-6 mb-3">
                            <label class="form-label">Status</label>
                            <select name="status" class="form-select">
                                <option value="draft">Draft</option>
                                <option value="sent">Sent</option>
                            </select>
                        </div>
                        <div class="col-6 mb-3">
                            <label class="form-label">Tax Rate (%)</label>
                            <input type="number" name="tax_rate" class="form-control" 
                                   value="0" step="0.01" min="0" max="100">
                        </div>
                    </div>
                    <div class="mb-3">
                        <label class="form-label">Notes</label>
                        <textarea name="notes" class="form-control" rows="2"></textarea>
                    </div>
                </div>
            </div>
        </div>

        <!-- Line Items -->
        <div class="col-md-6">
            <div class="card mb-4">
                <div class="card-header d-flex justify-content-between">
                    <h5 class="mb-0">Line Items</h5>
                    <button type="button" class="btn btn-sm btn-success" onclick="addItem()">
                        <i class="bi bi-plus"></i> Add Item
                    </button>
                </div>
                <div class="card-body">
                    <div id="items-container">
                        <div class="item-row mb-3 p-3 border rounded">
                            <div class="row">
                                <div class="col-6 mb-2">
                                    <input type="text" name="item_description[]" 
                                           class="form-control" placeholder="Description" required>
                                </div>
                                <div class="col-2 mb-2">
                                    <input type="number" name="item_quantity[]" 
                                           class="form-control" value="1" min="1" required>
                                </div>
                                <div class="col-3 mb-2">
                                    <input type="number" name="item_price[]" 
                                           class="form-control" placeholder="Price" 
                                           step="0.01" min="0" required>
                                </div>
                                <div class="col-1 mb-2">
                                    <button type="button" class="btn btn-sm btn-outline-danger"
                                            onclick="removeItem(this)">
                                        <i class="bi bi-x"></i>
                                    </button>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <div class="d-flex gap-2">
        <button type="submit" class="btn btn-primary btn-lg">
            <i class="bi bi-check-lg"></i> Create Invoice
        </button>
        <a href="/invoices" class="btn btn-secondary btn-lg">Cancel</a>
    </div>
</form>

<script>
function addItem() {
    const container = document.getElementById('items-container');
    const newRow = document.querySelector('.item-row').cloneNode(true);
    
    // Clear values
    newRow.querySelectorAll('input').forEach(input => {
        if (input.type !== 'number') input.value = '';
        else if (input.name.includes('quantity')) input.value = '1';
        else input.value = '';
    });
    
    container.appendChild(newRow);
}

function removeItem(btn) {
    const rows = document.querySelectorAll('.item-row');
    if (rows.length > 1) {
        btn.closest('.item-row').remove();
    }
}
</script>
{% endblock %}
