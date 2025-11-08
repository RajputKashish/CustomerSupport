@echo off
echo Starting AI Customer Support Agent...
echo.
echo Make sure you have:
echo 1. OpenAI API key ready
echo 2. (Optional) Qdrant running for memory features
echo.
cd /d "%~dp0"
python -m streamlit run customer_support_agent.py
pause

