import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
static targets = ["template", "passengers"]

connect() {
  this.passengerIndex = this.passengersTarget.children.length
}

addPassForm() {
  const html = this.templateTarget.innerHTML.replaceAll("INDEX", this.passengerIndex)

  this.passengersTarget.insertAdjacentHTML("beforeend", html)

  this.passengerIndex++
}
}

