import { Controller } from "@hotwired/stimulus";

// Connects to data-controller="link-card"
export default class extends Controller {
  connect() {
    const copyBtn = this.element.querySelector(".stim-copy");
    copyBtn.onclick = async () => {
      navigator.clipboard.writeText(copyBtn.dataset.linkUrl);

      copyBtn.animate(
        [
          { transform: "scale(1.1) rotate(5deg)" },
          { transform: "scale(0.95) rotate(-5deg)" },
          { transform: "scale(1)" },
        ],
        { duration: 400 },
      );
    };
  }
}
