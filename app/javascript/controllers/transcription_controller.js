import { Controller } from "@hotwired/stimulus"

// Connects to data-controller="transcription"
export default class extends Controller {
  static targets = ["live", "full", "summary", "startBtn", "stopBtn"]

  connect() {
    this.recognition = null
    this.fullText = ""
    this.isListening = false
    this.setupSpeechRecognition()
  }

  setupSpeechRecognition() {
    const SpeechRecognition =
      window.SpeechRecognition || window.webkitSpeechRecognition

    if (!SpeechRecognition) {
      this.liveTarget.textContent =
        "Your browser does not support SpeechRecognition. Try Chrome or Edge."
      this.startBtnTarget.disabled = true
      return
    }

    this.recognition = new SpeechRecognition()
    this.recognition.continuous = true
    this.recognition.interimResults = true
    this.recognition.lang = "en-US"

    this.recognition.onresult = (event) => {
      let interimTranscript = ""
      let finalTranscript = this.fullText

      for (let i = event.resultIndex; i < event.results.length; ++i) {
        const transcript = event.results[i][0].transcript
        if (event.results[i].isFinal) {
          finalTranscript += transcript + " "
        } else {
          interimTranscript += transcript
        }
      }

      this.fullText = finalTranscript
      this.liveTarget.textContent = this.fullText + " " + interimTranscript
    }

    this.recognition.onerror = (event) => {
      console.error("SpeechRecognition error:", event.error)
    }

    this.recognition.onend = () => {
      this.isListening = false
      this.startBtnTarget.disabled = false
      this.stopBtnTarget.disabled = true
    }
  }

  startListening(event) {
    event.preventDefault()
    if (!this.recognition || this.isListening) return

    this.fullText = ""
    this.liveTarget.textContent = "Listening..."
    this.fullTarget.textContent = ""
    this.summaryTarget.textContent = ""

    this.recognition.start()
    this.isListening = true
    this.startBtnTarget.disabled = true
    this.stopBtnTarget.disabled = false
  }

  stopListening(event) {
    event.preventDefault();
    debugger
    if (!this.recognition || !this.isListening) return;

    // Immediately update UI to show that recording has stopped
    this.isListening = false;
    this.startBtnTarget.disabled = false;
    this.stopBtnTarget.disabled = true;

    this.liveTarget.textContent = "Finalizing transcription...";

    try {
      this.recognition.stop();  // This will take a few seconds to fully stop
    } catch (e) {
      console.warn("Recognition stop error:", e);
    }

    // Add fallback to handle delay from browser Speech API
    setTimeout(() => {
    }, 800);

    // Check if there's text to send
    const text = this.fullText.trim();
    if (!text) {
      this.fullTarget.textContent = "No speech detected.";
      console.log("⚠ No text captured to send to Rails API.");
      return;
    }


    // Show saving message
    this.fullTarget.textContent = "Saving & summarizing...";
    this.summaryTarget.textContent = "";

    // Send to backend
    fetch("/transcriptions", {
      method: "POST",
      headers: {
        "Content-Type": "application/json",
        "X-CSRF-Token": this.getMetaValue("csrf-token"),
      },
      body: JSON.stringify({ text }),
    })
      .then((response) => {
        return response.json();
      })
      .then((data) => {
        if (data.error || data.errors) {
          this.fullTarget.textContent = `Error: ${
            data.error || data.errors.join(", ")
          }`;
          return;
        }

        this.fullTarget.textContent = data.text || "";
        this.summaryTarget.textContent =
          data.summary || "No summary returned from server.";
      })
      .catch((error) => {
        this.fullTarget.textContent = "Error talking to server.";
      });
  }

  getMetaValue(name) {
    const element = document.querySelector(`meta[name="${name}"]`)
    return element && element.getAttribute("content")
  }
}
