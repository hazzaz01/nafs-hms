
<p><img src="https://track.infyom.com/assets/img/logo-red-black.png"></p>

## Hospital Management System

## Installation Step

Clone a Project

- Run `composer install`
- Run `php artisan key:generate`
- Run `php artisan jwt:secret`
- **Setup .env file**
- **Run migration `php artisan migrate`**
- **Run seeder `php artisan db:seed`**
- **Create virtual host with name `local.hms.com`**
- **Run `npm install`**
- **Build the frontend assets:**

  ```powershell
  # Required on newer Node.js versions because this project's legacy Webpack
  # build uses an OpenSSL algorithm that is disabled by default.
  $env:NODE_OPTIONS="--openssl-legacy-provider"
  npm run dev
  ```
