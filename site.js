// copy buttons: put the command next to them on the clipboard, counted as a GoatCounter event
for (const button of document.querySelectorAll("button[data-copy]")) {
  button.addEventListener("click", () => {
    navigator.clipboard.writeText(document.getElementById(button.dataset.copy).textContent).then(() => {
      button.textContent = "copied";
      if (window.goatcounter && window.goatcounter.count) window.goatcounter.count({ path: "copy-" + button.dataset.copy, title: "Copied the install command", event: true });
      setTimeout(() => (button.textContent = "copy"), 1500);
    });
  });
}
