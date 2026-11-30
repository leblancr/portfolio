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

Local changes do not automatically update the deployed website.
Deployment must be performed separately.
