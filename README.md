![DevTools Banner](docs/ReadmeThumbnail0.png)

![GitHub Created At](https://img.shields.io/github/created-at/Riku737/DevTools)
![GitHub last commit](https://img.shields.io/github/last-commit/Riku737/DevTools)
![Laravel](https://img.shields.io/badge/Laravel-FF2D20?logo=laravel&logoColor=white)
![PHP](https://img.shields.io/badge/PHP-777BB4?logo=php&logoColor=white)
![HTML5](https://img.shields.io/badge/HTML5-E34F26?logo=html5&logoColor=white)
![CSS3](https://img.shields.io/badge/CSS3-1572B6?logo=css3&logoColor=white)
![JavaScript](https://img.shields.io/badge/JavaScript-F7DF1E?logo=javascript&logoColor=black)

# DevTools

A web app that lists 150+ developer tools organized by categories and subcategories. It provides a searchable directory to help developers discover useful resources quickly.

---

## Project Highlights
- **MVC Laravel app:** Built with PHP and Laravel using controllers, routes, Eloquent models, and Blade layouts/components.
- **Structured database setup:** Uses migrations and seeders, with the initial database implemented through JSON files and SQLite for local development, plus XAMPP support in the original setup.
- **Frontend and UI:** Combines HTML, CSS, Bootstrap, Laravel, and JavaScript for a clean responsive interface.
- **Practical app flow:** Includes category-based browsing, search, and resource management for a real directory-style user experience.

![DevTools Home](docs/ReadmeThumbnail1.png)
![DevTools Category](docs/ReadmeThumbnail2.png)
![DevTools Search](docs/ReadmeThumbnail3.png)

---

## How to Install and Run

- **Requirement:** Docker Desktop.
- Build and start the app from the repository root:

```bash
docker compose up --build
```

Open `http://localhost:8080`. On first startup, Docker creates the SQLite database, runs migrations, and seeds the initial data. The SQLite database, uploaded files, and generated application key are kept in Docker volumes. Stop the app with `docker compose down`; remove the volumes as well only when you want to delete that persistent data:

```bash
docker compose down -v
```

To run Artisan commands in the running container:

```bash
docker compose exec app php artisan migrate
```

---

## How to Use

- Open `http://localhost:8080` and use the search box to find resources by name, description, or URL.
- Browse categories and subcategories from the UI to see grouped resources.
- To update or add data, edit the JSON files in `database/data/` and re-run the relevant seeders:

```bash
docker compose exec app php artisan db:seed --class='Database\Seeders\CategoriesSeeder'
docker compose exec app php artisan db:seed --class='Database\Seeders\SubcategoriesSeeder'
docker compose exec app php artisan db:seed --class='Database\Seeders\ResourcesSeeder'
```
