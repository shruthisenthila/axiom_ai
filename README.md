# Axiom Learning Labs

An intelligent learning platform with adaptive features for neurodiverse students, featuring AI-powered chat assistance, flashcards, spaced repetition, and adaptive learning quizzes.

## Features

- 🤖 **AI Chat Assistant** - Get help with learning questions
- 📇 **Smart Flashcards** - Upload study materials to generate flashcards
- 🔄 **Spaced Repetition** - Practice with scientifically-backed spaced repetition
- 📊 **Adaptive Learning** - Take quizzes tailored to your progress
- 📈 **Progress Tracking** - Monitor your learning journey

## Project Structure

```
axoim_ai/
├── backend/          # Express server with AI integrations
│   ├── server.js    # Main server file
│   └── uploads/     # Temporary file uploads
├── frontend/        # React + Vite application
│   └── src/
│       ├── components/
│       │   ├── ChatPage.jsx
│       │   ├── Flashcards.jsx
│       │   ├── AdaptiveLearning.jsx
│       │   └── Tracking.jsx
│       └── App.jsx
└── netlify.toml    # Netlify deployment config
```

## Getting Started

### Prerequisites

- Node.js 18+ and npm
- API keys:
  - Claude API key (Anthropic)
  - DeepSeek API key

### Installation

1. **Clone the repository**
```bash
git clone <your-repo-url>
cd axoim_ai
```

2. **Install dependencies**

Backend:
```bash
cd backend
npm install
```

Frontend:
```bash
cd ../frontend
npm install
```

3. **Set up environment variables**

Create `backend/.env`:
```env
CLAUDE_API_KEY=your_claude_api_key
DEEPSEEK_API_KEY=your_deepseek_api_key
PORT=3001
```

4. **Run the development servers**

Terminal 1 - Backend:
```bash
cd backend
npm start
```

Terminal 2 - Frontend:
```bash
cd frontend
npm run dev
```

5. **Open your browser**
- Frontend: http://localhost:5173
- Backend API: http://localhost:3001

## Deployment

### Quick Deploy to Netlify

1. **Push to GitHub**
```bash
git add .
git commit -m "Initial commit"
git push origin main
```

2. **Deploy Backend to Render**
   - Create account at https://render.com
   - New Web Service → Connect GitHub repo
   - Root directory: `backend`
   - Add environment variables
   - Deploy

3. **Deploy Frontend to Netlify**
   - Create account at https://netlify.com
   - Import from Git
   - Build command: `cd frontend && npm install && npm run build`
   - Publish directory: `frontend/dist`
   - Update `netlify.toml` with your backend URL

See `DEPLOYMENT.md` for detailed instructions.

## Tech Stack

- **Frontend**: React + Vite, CSS3
- **Backend**: Node.js + Express
- **AI**: Claude (Anthropic), DeepSeek
- **File Processing**: pdf-parse, multer

## API Endpoints

- `POST /api/chat` - Chat with AI assistant
- `POST /api/upload` - Upload file for adaptive learning
- `POST /api/ocr-flashcards` - Generate flashcards from upload

## License

MIT

## Support

For issues or questions, please open an issue on GitHub.
