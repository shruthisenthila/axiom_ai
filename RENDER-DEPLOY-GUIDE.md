# Deploy to Render - Step by Step Guide

## 🚀 Quick Deploy Steps

### Step 1: Push Code to GitHub

1. **Create a GitHub repository:**
   - Go to https://github.com/new
   - Name it: `axiom-learning-labs` (or any name you prefer)
   - Set it as **Public** or **Private**
   - Click "Create repository"

2. **Push your code:**
```bash
cd /Users/shruthisenthilarasu/Desktop/axoim_ai

# Initialize git (if not done)
git init
git add .
git commit -m "Initial commit - Ready for deployment"

# Add remote and push
git remote add origin https://github.com/YOUR-USERNAME/YOUR-REPO-NAME.git
git branch -M main
git push -u origin main
```

Replace `YOUR-USERNAME` and `YOUR-REPO-NAME` with your actual GitHub username and repository name.

---

### Step 2: Deploy Backend to Render

1. **Create Render account:**
   - Go to https://render.com
   - Click "Sign Up" (use GitHub to connect)

2. **Create New Web Service:**
   - Click "New +" button (top right)
   - Select "Web Service"
   - Connect your GitHub account if not connected

3. **Configure your backend:**
   - **Repository:** Select `axiom-learning-labs` (or your repo name)
   - **Name:** `axiom-ai-backend`
   - **Environment:** `Node`
   - **Region:** Choose closest to you (US West, US East, Europe)
   - **Branch:** `main`
   - **Root Directory:** `backend` ⚠️ **IMPORTANT**
   - **Build Command:** `npm install` (or leave empty)
   - **Start Command:** `node server.js`
   - **Instance Type:** Free (or paid if you want better performance)

4. **Add Environment Variables:**
   Click "Advanced" → "Add Environment Variable" and add these:
   
   ```
   NAME: CLAUDE_API_KEY
   VALUE: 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
   ```
   
   ```
   NAME: DEEPSEEK_API_KEY
   VALUE: sk-901d381bad9d4543830947c3e9f9ed1a
   ```
   
   ```
   NAME: PORT
   VALUE: 3001
   ```

5. **Deploy:**
   - Click "Create Web Service"
   - Wait 5-10 minutes for deployment
   - Watch the build logs (should see "Build succeeded")
   - Once deployed, you'll get a URL like: `https://axiom-ai-backend.onrender.com`

6. **Copy your backend URL:**
   Example: `https://axiom-ai-backend.onrender.com`

---

### Step 3: Deploy Frontend to Netlify

1. **Create Netlify account:**
   - Go to https://app.netlify.com
   - Click "Sign Up" (use GitHub)

2. **Import project:**
   - Click "Add new site" → "Import an existing project"
   - Choose "Deploy with GitHub"
   - Authorize Netlify
   - Select your repository: `axiom-learning-labs`

3. **Configure build settings:**
   - **Base directory:** `frontend`
   - **Build command:** `cd .. && cd frontend && npm install && npm run build`
   - **Publish directory:** `frontend/dist`
   - **Branch:** `main`

4. **Add environment variable:**
   - Go to "Site settings" → "Environment variables"
   - Add:
     ```
     Key: VITE_API_URL
     Value: https://your-backend-url.onrender.com
     ```
   Replace with your actual Render backend URL

5. **Deploy:**
   - Click "Deploy site"
   - Wait 3-5 minutes
   - Your site will be live at: `https://your-app-name.netlify.app`

---

### Step 4: Update Netlify Redirects

After deploying, update the `netlify.toml` file:

1. **Update the file:**
```bash
nano /Users/shruthisenthilarasu/Desktop/axoim_ai/netlify.toml
```

Change this line:
```toml
# API Proxy - Update this URL to your deployed backend
[[redirects]]
  from = "/api/*"
  to = "https://YOUR-BACKEND-URL.onrender.com/api/:splat"
```

2. **Commit and push:**
```bash
git add netlify.toml
git commit -m "Update backend URL in netlify config"
git push
```

Netlify will auto-deploy the changes.

---

## ✅ Test Your Deployment

Once both are deployed:

1. **Frontend:** Visit `https://your-app.netlify.app`
2. **Test navigation buttons:**
   - Click "Upload your study notes" → Should navigate to Flashcards
   - Click "Practice spaced repetition" → Should navigate to Flashcards
   - Click "Take adaptive learning quizzes" → Should navigate to Adaptive Learning
3. **Test features:**
   - Chat with the AI assistant
   - Upload files for flashcards
   - Take adaptive learning quizzes

---

## 🔧 Troubleshooting

### Backend not responding?
- Check Render logs for errors
- Verify environment variables are set correctly
- Test the API: `https://your-backend.onrender.com/api/chat`

### Frontend can't connect to backend?
- Check Netlify environment variable `VITE_API_URL`
- Verify `netlify.toml` redirect is updated
- Check browser console for CORS errors

### Build fails?
- Check build logs in Netlify/Render dashboard
- Verify Node.js version compatibility
- Check for missing dependencies

---

## 🎉 You're Done!

Your app is now live on the internet!

- Frontend: `https://your-app.netlify.app`
- Backend: `https://your-backend.onrender.com`

Bookmark these URLs and share with others!

