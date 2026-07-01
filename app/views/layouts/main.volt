<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>{{ appName }} - {% block title %}Dashboard{% endblock %}</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.0/font/bootstrap-icons.css" rel="stylesheet">
    <style>
        .sidebar {
            min-height: 100vh;
            background: #2c3e50;
        }
        .sidebar a {
            color: #ecf0f1;
            text-decoration: none;
            padding: 12px 20px;
            display: block;
        }
        .sidebar a:hover, .sidebar a.active {
            background: #34495e;
            color: #fff;
        }
        .content {
            padding: 20px;
        }
        .stat-card {
            border-left: 4px solid;
            padding: 20px;
            background: #fff;
            border-radius: 8px;
            box-shadow: 0 2px 4px rgba(0,0,0,0.1);
        }
        .stat-card.primary { border-color: #3498db; }
        .stat-card.success { border-color: #2ecc71; }
        .stat-card.warning { border-color: #f39c12; }
        .stat-card.info { border-color: #1abc9c; }
    </style>
</head>
<body>
    <div class="container-fluid">
        <div class="row">
            <!-- Sidebar -->
            <div class="col-md-2 sidebar p-0">
                <div class="p-3 text-white">
                    <h5><i class="bi bi-calculator"></i> {{ appName }}</h5>
                </div>
                <nav>
                    <a href="/dashboard" class="{% if router.getControllerName() == 'index' %}active{% endif %}">
                        <i class="bi bi-speedometer2"></i> Dashboard
                    </a>
                    <a href="/customers" class="{% if router.getControllerName() == 'customer' %}active{% endif %}">
                        <i class="bi bi-people"></i> Customers
                    </a>
                    <a href="/invoices" class="{% if router.getControllerName() == 'invoice' %}active{% endif %}">
                        <i class="bi bi-receipt"></i> Invoices
                    </a>
                </nav>
            </div>

            <!-- Main Content -->
            <div class="col-md-10 content">
                <!-- Flash Messages -->
                {{ flash.output() }}

                {% block content %}{% endblock %}
            </div>
        </div>
    </div>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
