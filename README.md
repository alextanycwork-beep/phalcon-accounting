# 🧾 Phalcon Accounting System

A learning project to master **Phalcon PHP Framework** — built for developers coming from Laravel.

## 📋 Features

- **Customer Management** — Full CRUD operations
- **Invoice System** — Create, edit, view invoices with line items
- **Dashboard** — Summary statistics and recent activity
- **Volt Templates** — Phalcon's Blade-equivalent template engine
- **Phalcon ORM** — Active Record pattern (similar to Eloquent)
- **Flash Messages** — Session-based notifications
- **Form Validation** — Model-level validation
- **Relationships** — hasMany, belongsTo associations

## 🚀 Quick Start

### Prerequisites

- PHP 8.1+ with Phalcon extension
- MySQL 5.7+ or MariaDB 10.3+
- Composer

### Installation

```bash
# 1. Install Phalcon extension
# Ubuntu/Debian
sudo apt-get install php8.1-phalcon

# macOS (via Homebrew)
brew install phalcon

# 2. Clone and setup
git clone <your-repo>
cd phalcon-accounting

# 3. Create database
mysql -u root -p < app/config/database.sql

# 4. Start PHP built-in server
php -S localhost:8000 -t public/

# 5. Visit http://localhost:8000
```

### Docker Setup (Easiest)

```bash
# Pull Phalcon Docker image
docker run -d \
  --name phalcon-accounting \
  -p 8080:80 \
  -v $(pwd):/var/www/html \
  phalconphp:stable

# Visit http://localhost:8080
```

## 📁 Project Structure

```
phalcon-accounting/
├── app/
│   ├── config/
│   │   ├── config.php          # App configuration
│   │   ├── services.php        # DI Container (ServiceProviders)
│   │   ├── routes.php          # Route definitions
│   │   └── database.sql        # Database schema + seed data
│   ├── controllers/
│   │   ├── ControllerBase.php  # Base controller
│   │   ├── IndexController.php # Dashboard
│   │   ├── CustomerController.php
│   │   └── InvoiceController.php
│   ├── models/
│   │   ├── Customer.php
│   │   ├── Invoice.php
│   │   └── InvoiceItem.php
│   └── views/
│       ├── layouts/main.volt   # Main layout (app.blade.php)
│       ├── index/dashboard.volt
│       ├── customer/           # Customer CRUD views
│       └── invoice/            # Invoice CRUD views
├── public/
│   └── index.php               # Entry point
├── storage/cache/volt/         # Compiled templates
└── composer.json
```

## 🎓 Laravel → Phalcon Cheat Sheet

| Concept | Laravel | Phalcon |
|---------|---------|---------|
| Template | `{{ $var }}` | `{{ var }}` |
| Layout | `@extends('app')` | `{% extends "layouts/main.volt" %}` |
| Section | `@section('content')` | `{% block content %}` |
| Loop | `@foreach($items as $item)` | `{% for item in items %}` |
| If | `@if($condition)` | `{% if condition %}` |
| ORM Find | `User::find(1)` | `User::findFirst(1)` |
| ORM Query | `User::where('active', 1)->get()` | `User::find("active = 1")` |
| Create | `$user = new User; $user->save()` | Same! |
| Validation | `$request->validate([...])` | `model->validation()` |
| Flash | `session()->flash('success', 'msg')` | `$this->flash->success('msg')` |
| Redirect | `return redirect('/path')` | `return $this->response->redirect('/path')` |
| Config | `config('app.name')` | `$config->application->name` |
| DI Container | `app(UserService::class)` | `$this->di->get('userService')` |

## 🛠️ Practice Tasks

Try these to deepen your understanding:

### Beginner
1. Add a "Phone" field to invoices
2. Create a "Products" CRUD (similar to Customers)
3. Add search functionality to customer list

### Intermediate
4. Add user authentication (login/register)
5. Create an API endpoint that returns invoices as JSON
6. Add pagination to customer and invoice lists
7. Implement PDF export for invoices

### Advanced
8. Add a "Recurring Invoices" feature
9. Implement role-based access control
10. Add charts/graphs to dashboard
11. Create a Vue.js frontend that consumes your API

## 📚 Resources

- [Phalcon Documentation](https://docs.phalcon.io)
- [Volt Template Engine](https://docs.phalcon.io/latest/volt/)
- [Phalcon ORM](https://docs.phalcon.io/latest/db-models/)
- [Phalcon DevTools](https://docs.phalcon.io/latest/devtools/)

## 🎯 Interview Tips

When asked about Phalcon:

> "Phalcon is a PHP framework delivered as a C-extension, which gives it native performance. Unlike Laravel which runs entirely in PHP, Phalcon's core is compiled into PHP itself. This means lower memory usage and faster execution. The Volt template engine is similar to Blade, and the ORM follows the Active Record pattern like Eloquent."

Key selling points:
- **Performance**: 3-10x faster than other PHP frameworks
- **Memory**: Lower RAM usage due to C-level optimizations
- **Security**: Built-in protections against XSS, SQL injection, CSRF
- **Architecture**: MVC pattern with Dependency Injection
