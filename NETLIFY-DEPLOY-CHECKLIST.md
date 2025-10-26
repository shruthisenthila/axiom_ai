# Netlify Deployment Checklist

## 📋 Quick Deploy Steps

### Step 1: Prepare Your Code

✅ **Your project is located at:** `/Users/shruthisenthilarasu/Desktop/axoim_ai`

✅ **Files ready for deployment:**
- ✅ Frontend React app
- ✅ Backend Express server
- ✅ Navigation buttons working (all redirects implemented)
- ✅ netlify.toml configured
- ✅ .gitignore created

### Step 2: Push to GitHub

```bash
cd /Users/shruthisenthilarasu/Desktop/axoim_ai

# Initialize git (if not already done)
git init
git add .
git commit -m "Ready for Netlify deployment"

# Add remote and push
git remote add origin <your-github-repo-url>
git branch -M main
git push -u origin main
```

### Step 3: Deploy Backend to Render

1. **Go to** https://render.com
2. **Sign up/Login**
3. **Click** "New +" → "Web Service"
4. **Connect** your GitHub repository
5. **Configure:**
   - **Name:** `axiom-ai-backend`
   - **Region:** Choose closest to your users
   - **Root Directory:** `backend`
   - **Build Command:** Leave empty or `npm install`
   - **Start Command:** `node server.js`
   - **Environment:** `Node`
6. **Add Environment Variables:**
   ```
   CLAUDE_API_KEY=<your-key>
   DEEPSEEK_API_KEY=<your-key>
   PORT=3001
   ```
7. **Click** "Create Web Service"
8. **Wait** for deployment (~5 minutes)
9. **Copy** the URL (e.g., `https://axiom-ai-backend.onrender.com`)

### Step 4: Deploy Frontend to Netlify

1. **Go to** https://app.netlify.com
2. **Sign up/Login**
3. **Click** "Add new site" → "Import an existing project"
4. **Connect** your GitHub repository
5. **Configure build settings:**
   - **Build command:** `cd frontend && npm install && npm run build`
   - **Publish directory:** `frontend/dist`
   - **Branch:** `main`
6. **Before deploying**, update `netlify.toml`:
   - Open `netlify.toml`
   - Replace `https://your-backend-url.onrender.com` with your actual Render URL
7. **Click** "Deploy site"
8. **Wait** for build (~3 minutes)

### Step 5: Update Environment Variables in Netlify

1. In Netlify dashboard, go to **Site settings** → **Environment variables**
2. **Add variable:**
   ```
   VITE_API_URL = https://your-backend-url.onrender.com
   ```
3. **Trigger** a new deploy (go to Deploys → Trigger deploy)

### Step 6: Test Your Deployment

✅ Visit your Netlify URL  
✅ Try the chat feature  
✅ Test flashcard upload  
✅ Test adaptive learning  

## 🎯 Your Navigation is Ready!

Your buttons on the first page will now:
- 📝 **Upload your study notes** → Goes to Flashcards page
- 🔄 **Practice spaced repetition** → Goes to Flashcards page  
- 📊 **Take adaptive learning quizzes** → Goes to Adaptive Learning page
- 📚 **Access database** → Stays in Chat

## 🔧 Troubleshooting

### Backend not responding?
- Check Render logs
- Verify environment variables are set
- Test the API directly: `https://your-backend.onrender.com/api/chat`

### Frontend API errors?
- Check Netlify environment variables
- Verify `netlify.toml` redirect URL
- Check browser console for errors

### CORS errors?
- Backend already has CORS enabled
- If issues persist, check Render logs

## 📞 Need Help?

All configuration files are ready:
- ✅ `netlify.toml` - Netlify config
- ✅ `DEPLOYMENT.md` - Detailed deployment guide
- ✅ `README.md` - Project documentation
- ✅ `.gitignore` - Git ignore rules

Your project structure:
```
/Users/shruthisenthilarasu/Desktop/axoim_ai/
├── backend/
├── frontend/
├── netlify.toml
├── DEPLOYMENT.md
└── README.md
```

**You're all set! Just push to GitHub and deploy! 🚀**

