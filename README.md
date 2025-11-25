
# Voice Transcription & AI Summarization (Ruby on Rails + OpenAI)

A Ruby on Rails web application that lets users **record their voice**, see **live transcription directly in the browser**, and after stopping, receive a **full transcription** and an **AI-generated summary** using the OpenAI API.

---

## Features

| Feature | Status |
|---------|--------|
| Voice recording using browser microphone | ✔ |
| Live transcription while speaking | ✔ |
| Stop & generate full transcription | ✔ |
| AI-based smart summary (OpenAI gpt-3.5/gpt-4o-mini) | ✔ |
| StimulusJS frontend | ✔ |
| Rails API backend | ✔ |
| Error handling for API failure / rate limits | ✔ |

---

## Tech Stack

**Frontend**
- StimulusJS
- JavaScript Web Speech API
- Tailwind CSS (optional)

**Backend**
- Ruby 3.0.6
- Rails 7.1.6
- PostgreSQL
- OpenAI Ruby Client
- Faraday (for API handling)

---

## Setup Instructions

### 1️⃣ Clone the Project

```bash
git clone https://github.com/yourusername/voice_transcriber.git
cd voice_transcriber
````

---

### 2️⃣ Install Ruby & Rails

```bash
rvm install 3.0.6
rvm use 3.0.6 --default
gem install rails -v 7.1.6
```

---

### 3️⃣ Install dependencies

```bash
bundle install
yarn install --check-files
```

---

### 4️⃣ Setup PostgreSQL

```bash
rails db:create
rails db:migrate
```

---

### 5️⃣ Set OpenAI API Key

1. Visit: [https://platform.openai.com/api-keys](https://platform.openai.com/api-keys)
2. Click **Create new secret key**
3. Copy the API key (starts with `sk-...`)

Create `.env` file (if missing):

```env
OPENAI_API_KEY=your_openai_key_here
```

Load it in terminal (temporary):

```bash
export OPENAI_API_KEY="your_openai_key_here"
```

---

### 6️⃣ Start the server

```bash
rails server
```

Visit [http://localhost:3000/transcribe](http://localhost:3000/transcribe)

---

## How It Works

```
 Start ➝ Browser records voice ➝ Live transcription appears
 Stop ➝ Text sent to Rails ➝ OpenAI generates summary
 Display full transcript + summary
```

---

## Common OpenAI Issues

| Issue                 | Reason                   | Fix                                |
| --------------------- | ------------------------ | ---------------------------------- |
| 429 Too Many Requests | Rate limit or no billing | Enable billing in OpenAI dashboard |
| 401 Unauthorized      | Invalid API key          | Check `.env` or key format         |
| Summary fails         | Very short input         | Require minimum text               |

---

## Author

**Jay Thakur**
📧 [jay.thakur.sdb@gmail.com](mailto:jay.thakur.sdb@gmail.com)
🛠 OpenAI | Rails | StimulusJS | Voice AI

---