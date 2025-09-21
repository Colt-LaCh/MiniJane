import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["input"]

  connect() {
    if (this.hasInputTarget) {
      this.inputTarget.addEventListener("change", () => {
        this.element.requestSubmit()
      })
    }
  }
}