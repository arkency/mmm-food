import { Controller } from "@hotwired/stimulus"
import debounce from "debounce"
// Connects to data-controller="search"
export default class extends Controller {
  connect() {
    console.log("search controller connected ✅")
    this.submit = debounce(this.submit, 300)
  }

  submit() {
    this.element.requestSubmit();
  }
  

}
