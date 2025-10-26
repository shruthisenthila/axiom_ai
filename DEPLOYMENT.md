# Deployment Guide for Axiom AI

This application consists of two parts:
1. **Frontend** - React app that can be deployed on Netlify
2. **Backend** - Express server that needs to be deployed separately (Render, Railway, etc.)

## Option 1: Deploy on Netlify + Render

### Frontend on Netlify

1. **Create a Netlify account** at https://app.netlify.com
2. **Connect your repository**:
   - Go to "Add new site" → "Import an existing project"
   - Connect to your Git provider (GitHub, GitLab, etc.)
   - Select your repository
3. **Configure build settings**:
   - Build command: `cd frontend && npm install && npm run build`
   - Publish directory: `frontend/dist`
4. **Set environment variables** in Netlify Dashboard:
   - `VITE_API_URL` = Your backend URL (e.g., `https://your-app.onrender.com`)

### Backend on Render

1. **Create a Render account** at https://render.com
2. **Create a new Web Service**:
   - Connect your Git repository
   - Set the following:
     - Name: `axiom-ai-backend`
     - Region: Choose closest to you
     - Branch: `main`
     - Root Directory: `backend`
     - Environment: `Node`
     - Build Command: `npm install`
     - Start Command: `node server.js`
     - Instance Type: Free tier is fine
3. **Add environment variables**:
   - `CLAUDE_API_KEY` = Your Claude API key
   - `DEEPSEEK_API_KEY` = Your DeepSeek API key
   - `PORT` = `3001`
4. **Copy the backend URL** (e.g., `https://axiom-ai-backend.onrender.com`)
5. **Update Netlify environment variables** with your backend URL

### Update API calls

After deploying, you'll need to update the Netlify `netlify.toml` to point to your deployed backend:

```toml
[[redirects]]
  from = "/api/*"
  to = "https://your-backend-url.onrender.com/api/:splat"
  status = 200
  force = true
```

## Option 2: Manual Deployment (Testing)

If you want to test locally first:

1. **Start the backend**:
```bash
cd backend
npm install
npm start
```

2. **Start the frontend**:
```bash
cd frontend
npm install
npm run dev
```

3. **Update environment variables**:
   - Create `.env` in the backend directory with your API keys
   - Create `.env` in the frontend directory if needed

## Environment Variables Required

### Backend (.env)
```
CLAUDE_API_KEY=your_claude_api_key
DEEPSEEK_API_KEY=your_deepseek_api_key
PORT=3001
```

### Frontend (.env)
```
VITE_API_URL=https://your-backend-url.onrender.com
```

## Deploy Backend on Railway (Alternative)

1. Create account at https://railway.app
2. New Project → Deploy from GitHub
3. Select your repository
4. Add environment variables
5. Railway will auto-deploy

## Testing Your Deployment

After deploying:
1. Frontend should be accessible at `https://your-app.netlify.app`
2. Backend API at `https://your-backend.onrender.com/api/chat`
3. Test the chat functionality
4. Test file uploads
5. Test flashcards
6. Test adaptive learning quizzes

## Troubleshooting

- **CORS errors**: Ensure backend has CORS enabled (already in server.js)
- **API 404**: Check that VITE_API_URL is set correctly
- **File uploads failing**: Check backend logs on Render/Railway dashboard
- **Build fails**: Check Netlify deploy logs for specific errors

