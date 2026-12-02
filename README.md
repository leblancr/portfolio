# Portfolio Website

Personal portfolio showcasing backend engineering and AI application projects.

## Technologies

- HTML5
- CSS3
- JavaScript (ES modules)
- Python 3 (local preview server)

## Requirements

- Python 3
- A modern web browser with JavaScript module support

No Node.js, npm, database, or virtual environment is required.

## Run Locally

From a terminal:

    cd ~/projects/portfolio
    python -m http.server 8000

Open http://localhost:8000/ in your browser.

## Stop the Server

Press Ctrl+C in the terminal running the server.

## Project Structure

    portfolio/
    ├── index.html
    ├── style.css
    ├── js/
    │   ├── projects.js
    │   ├── render.js
    │   └── main.js
    ├── images/
    └── README.md

## Architecture

- `projects.js` contains the project data, descriptions, screenshots, and URLs.
- `render.js` creates project cards and their links using reusable functions.
- `main.js` initializes the page and handles screenshot interactions.
- `index.html` provides the page structure.
- `style.css` controls presentation and responsive layout.

Projects are added or edited in `js/projects.js`. The shared renderer automatically displays their cards and available links.

## Making Changes

Edit project information in `js/projects.js`.
Edit card rendering in `js/render.js`.
Edit application behavior in `js/main.js`.
Edit appearance in `style.css`.

Refresh the browser after saving changes.

## Deployment

Public website: https://skyebeau.com/

Local changes do not automatically update the public website. Local and VPS deployment are separate.

### Local preview

For a temporary development preview, run:

    cd ~/projects/portfolio
    python -m http.server 8000

Open http://localhost:8000/. Stop the server with Ctrl+C.

### Local deployment — Arch Linux

To install the current working tree on the local workstation, run:

    cd ~/projects/portfolio
    deploy/deploy-local.sh

The script validates the required Portfolio files and project URLs, installs the site under `/var/www/portfolio/`, synchronizes the JavaScript and image directories, and checks the Nginx response.

Local URL: http://localhost/portfolio/

### VPS deployment — GitHub Actions

Push changes to the `main` branch:

    git add .
    git commit -m "Describe the Portfolio changes"
    git push origin main

The workflow at `.github/workflows/deploy.yml` deploys the Portfolio to `/var/www/portfolio/` on the VPS. It also supports manual execution through the GitHub Actions tab.

Required GitHub repository secrets:

- `VPS_HOST`
- `VPS_USER`
- `VPS_SSH_KEY`

The workflow transfers the site over SSH and installs it with root ownership. It does not run the local deployment script.

### Web directory layout

    /var/www/
    ├── portfolio/
    ├── crypto-charts/
    └── other applications/
