import { projects } from "./projects.js";
import { renderProjects } from "./render.js";

const projectGrid = document.querySelector("#project-grid");
const screenshotDialog = document.querySelector("#screenshot-dialog");
const screenshotImage = document.querySelector("#screenshot-image");
const screenshotClose = document.querySelector(".screenshot-close");

renderProjects(projects, projectGrid);

projectGrid.addEventListener("click", (event) => {
    const trigger = event.target.closest("[data-screenshot]");

    if (!trigger) {
        return;
    }

    screenshotImage.src = trigger.dataset.screenshot;
    screenshotImage.alt = trigger.dataset.alt;
    screenshotDialog.showModal();
});

function closeScreenshot() {
    screenshotDialog.close();
}

screenshotClose.addEventListener("click", closeScreenshot);

screenshotDialog.addEventListener("click", (event) => {
    if (event.target === screenshotDialog) {
        closeScreenshot();
    }
});

screenshotDialog.addEventListener("close", () => {
    screenshotImage.removeAttribute("src");
});
