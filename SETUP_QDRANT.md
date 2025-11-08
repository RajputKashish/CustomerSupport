# Setting Up Qdrant for Memory Features

## Option 1: Install Docker Desktop (Recommended)

### Step 1: Download Docker Desktop
1. Go to: https://www.docker.com/products/docker-desktop/
2. Download Docker Desktop for Windows
3. Run the installer and follow the setup wizard
4. Restart your computer if prompted

### Step 2: Start Docker Desktop
1. Open Docker Desktop from the Start menu
2. Wait for it to fully start (you'll see "Docker Desktop is running" in the system tray)

### Step 3: Start Qdrant
Open PowerShell or Command Prompt and run:
```powershell
docker run -d -p 6333:6333 -p 6334:6334 --name qdrant qdrant/qdrant
```

### Step 4: Verify Qdrant is Running
Open your browser and go to: http://localhost:6333/dashboard
You should see the Qdrant dashboard.

### Step 5: Restart Your Streamlit App
The app will automatically detect Qdrant and enable memory features.

---

## Option 2: Use Qdrant Cloud (No Docker Required)

1. Sign up for free at: https://cloud.qdrant.io/
2. Create a cluster
3. Get your API key and endpoint URL
4. Update the code to use the cloud endpoint (see below)

---

## Option 3: Continue Without Memory (Current State)

The app works fine without Qdrant! Memory features will be disabled, but you can still:
- Chat with the AI agent
- Generate synthetic data
- Use all other features

Memory features just add the ability to remember past conversations across sessions.

