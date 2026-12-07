import { Controller } from "@hotwired/stimulus";

export default class extends Controller {
  static values = {
    message: String,
  };

  connect() {
    const message = this.messageValue;
    this.element.remove();

    if (message) {
      window.alert(message);
    }
  }
}
