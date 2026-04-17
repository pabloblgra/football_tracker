import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["tab", "panel"]

  switch(event) {
    const selectedTab = event.currentTarget
    const panelId = selectedTab.dataset.panel

    // Update Tabs
    this.tabTargets.forEach(tab => {
      tab.classList.remove("bg-blue-600", "text-white")
      tab.classList.add("bg-gray-100", "text-gray-600")
    })
    selectedTab.classList.remove("bg-gray-100", "text-gray-600")
    selectedTab.classList.add("bg-blue-600", "text-white")

    // Update Panels
    this.panelTargets.forEach(panel => {
      panel.classList.add("hidden")
      if (panel.id === panelId) {
        panel.classList.remove("hidden")
      }
    })
  }
}
