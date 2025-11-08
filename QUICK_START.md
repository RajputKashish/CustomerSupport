# 🚀 Quick Start Guide

## How to Run the AI Customer Support Agent

### Prerequisites
- ✅ Python 3.8+ installed
- ✅ Dependencies installed (`pip install -r requirements.txt`)
- ✅ OpenAI API key (get one at https://platform.openai.com/)

---

## 🎯 Method 1: Double-Click (Easiest)

1. **Double-click** `run_app.bat` in the project folder
2. Wait for your browser to open automatically
3. The app will be at `http://localhost:8501`

---

## 🎯 Method 2: Command Line

### Windows (PowerShell/CMD):
```powershell
cd c:\Projects\awesome-llm-apps-main\advanced_ai_agents\single_agent_apps\ai_customer_support_agent
streamlit run customer_support_agent.py
```

### Mac/Linux:
```bash
cd /path/to/ai_customer_support_agent
streamlit run customer_support_agent.py
```

---

## 🎯 Method 3: Python Module

```bash
python -m streamlit run customer_support_agent.py
```

---

## 📝 Using the App

1. **Enter your OpenAI API Key**
   - Paste your API key in the text field at the top
   - Get one at: https://platform.openai.com/api-keys

2. **Enter a Customer ID**
   - Type any customer ID (e.g., "customer123")
   - This helps organize conversations

3. **Optional: Enable Memory Features**
   - Check/uncheck the "Enable Memory Features" checkbox
   - Requires Qdrant (see setup below)

4. **Start Chatting!**
   - Type your message in the chat input
   - The AI will respond as a customer support agent

5. **Optional: Generate Synthetic Data**
   - Click "Generate Synthetic Data" in the sidebar
   - Creates sample customer data for testing

---

## 🔧 Optional: Setup Qdrant for Memory

If you want persistent memory across sessions:

### Option A: Local Qdrant (Docker)
1. Install Docker Desktop: https://www.docker.com/products/docker-desktop/
2. Start Docker Desktop
3. Run: `docker run -p 6333:6333 qdrant/qdrant`
4. Or double-click `start_qdrant.bat`
5. Restart the app

### Option B: Qdrant Cloud
1. Sign up at: https://cloud.qdrant.io
2. Create a cluster
3. Get your endpoint URL and API key
4. Update the code to use cloud endpoint

### Option C: Disable Memory
- Uncheck "Enable Memory Features" in the sidebar
- App works perfectly without it!

---

## 🛑 Stopping the App

- Press `Ctrl+C` in the terminal
- Or close the terminal window
- Or close the browser tab

---

## ❓ Troubleshooting

### Port Already in Use
If port 8501 is busy, use a different port:
```bash
streamlit run customer_support_agent.py --server.port 8502
```

### Dependencies Missing
```bash
pip install -r requirements.txt
```

### Qdrant Connection Error
- This is normal if Qdrant isn't running
- Uncheck "Enable Memory Features" to disable it
- Or set up Qdrant using one of the options above

---

## 📚 Need Help?

- Check `README.md` for more details
- Check `SETUP_QDRANT.md` for Qdrant setup
- All features work without Qdrant!

