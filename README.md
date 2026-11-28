# Ecome DIU

A full-stack e-commerce web application built with **Laravel 13**, **Vue 3**, **Vite**, and **Tailwind CSS**.

## Tech Stack

- **Backend:** PHP 8.4+, Laravel 13, Laravel Sanctum, `nwidart/laravel-modules`
- **Frontend:** Vue 3, Vue Router, Pinia, Tailwind CSS, Vite 5
- **Database:** MySQL / MariaDB (SQL dump included at `database/readyecommerce.sql`)

## Prerequisites

- PHP >= 8.4
- Composer
- Node.js & npm
- MySQL / MariaDB

## Local Setup

1. **Clone the repository**
   ```bash
   git clone https://github.com/sheikhshariarnehal/ecome-diu.git
   cd ecome-diu
   ```

2. **Install dependencies**
   ```bash
   composer install
   npm install
   ```

3. **Configure environment**
   ```bash
   cp .env.example .env
   php artisan key:generate
   ```
   Update `.env` with your database credentials (`DB_DATABASE`, `DB_USERNAME`, `DB_PASSWORD`).

4. **Set up the database**
   Either run migrations:
   ```bash
   php artisan migrate
   ```
   Or import the provided SQL dump `database/readyecommerce.sql` into your database.

## Running the App

Start both the Laravel backend and the Vite frontend dev server in separate terminals:

```bash
# Terminal 1 — Laravel backend
php artisan serve

# Terminal 2 — Vite frontend
npm run dev
```

Open `http://127.0.0.1:8000` in your browser.

For production assets:
```bash
npm run build
```
