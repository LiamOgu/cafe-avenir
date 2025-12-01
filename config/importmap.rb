# Use importmap to manage JS imports for Stimulus
pin "application", preload: true
pin "@hotwired/stimulus", to: "https://ga.jspm.io/npm:@hotwired/stimulus@3.2.1/dist/stimulus.js"
pin_all_from "app/javascript/controllers", under: "controllers"
