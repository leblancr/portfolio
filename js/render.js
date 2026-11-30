function createElement(tag, className, text) {
    const element = document.createElement(tag);

    if (className) {
        element.className = className;
    }

    if (text !== undefined) {
        element.textContent = text;
    }

    return element;
}

function renderImage(project) {
    if (!project.image) {
        return null;
    }

    const button = createElement("button", "screenshot-trigger");
    button.type = "button";
    button.dataset.screenshot = project.image;
    button.dataset.alt = project.imageAlt || project.title;
    button.setAttribute("aria-label", `Enlarge ${project.title} screenshot`);

    const image = createElement("img");
    image.src = project.image;
    image.alt = project.imageAlt || project.title;
    image.loading = "lazy";

    button.append(image);
    return button;
}

function renderLinks(links) {
    if (!links?.length) {
        return null;
    }

    const container = createElement("div", "project-links");

    for (const link of links) {
        const anchor = createElement("a", "", link.label);
        anchor.href = link.url;
        anchor.target = "_blank";
        anchor.rel = "noopener noreferrer";
        container.append(anchor);
    }

    return container;
}

export function renderProjects(projects, container) {
    const fragment = document.createDocumentFragment();

    for (const project of projects) {
        const card = createElement("article", "project-card");

        const image = renderImage(project);
        if (image) {
            card.append(image);
        }

        card.append(createElement("h3", "", project.title));
        card.append(createElement("p", "", project.technologies));
        card.append(createElement("p", "", project.description));

        for (const detail of project.details || []) {
            const paragraph = createElement("p");
            const label = createElement("strong", "", detail.label + " ");
            paragraph.append(label, document.createTextNode(detail.text));
            card.append(paragraph);
        }

        const links = renderLinks(project.links);
        if (links) {
            card.append(links);
        }

        fragment.append(card);
    }

    container.replaceChildren(fragment);
}
