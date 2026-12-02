import { projects } from "./projects.js?v=8e2fac35b821";
import { renderProjects } from "./render.js?v=bc5e4b9dc9dc";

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
