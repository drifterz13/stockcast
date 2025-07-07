import { Controller } from "@hotwired/stimulus"

// Connects to data-controller="flash"
export default class extends Controller {
  static targets = ["alert"]

  connect() {
    this.fadeIn();

    setTimeout(() => {
      this.fadeOut();
    }, 2500)
  }

  fadeIn() {
    this.alertTarget.classList.remove("opacity-0");
    this.alertTarget.classList.add("opacity-100");
  }

  fadeOut() {
    this.alertTarget.classList.remove("opacity-100");
    this.alertTarget.classList.add("opacity-0");
  }

  remove(event) {
    if (event.type === "transitionend" && this.alertTarget.classList.contains("opacity-0")) {
      this.alertTarget.remove();
    }
  }
}
