This is a simple password strength testing tool built with a FastAPI backend (Python) and a frontend in HTML/CSS. It provides real-time feedback on how strong a password is, based on rules defined in a configuration file (rules.json), along with scoring via the zxcvbn algorithm.

Users can enter a username and password, and the system will return feedback like “Weak” or “Strong” along with improvement tips.

🔧 What’s Included in the Folder

index.html – the frontend page to enter username and password

style.css - the stylesheet that defines the layout and appearance of the frontend

main.py – the FastAPI backend that validates password strength

rules.json – configurable password rules

requirements.txt – list of Python packages needed

start_server.bat – a one-click Windows script to set up and run the backend

README.txt – this guide

🧠 What is a virtual environment (venv)?
A virtual environment (venv) is a self-contained Python environment. It keeps your project’s libraries separate from your system’s Python installation so that you don’t break or clutter your global Python setup.

This project uses a venv so you and anyone else can install dependencies in a clean and isolated way.

📦 Required Python Packages
These are automatically installed using the start_all.bat script:

fastapi – the web framework for the backend API

uvicorn – the server that runs the FastAPI app

pydantic – used to define and validate input data

zxcvbn – the password scoring library

✅ How to Run This Project (Windows)

Step 1: Make sure Python is installed

You must have Python 3.8 or newer installed

Download from https://www.python.org/downloads/

During install, check the box that says “Add Python to PATH”

Step 2: Start the project using the .bat file

Double-click start_server.bat

This will:

Create a virtual environment (if not already created)

Activate it

Install required packages from requirements.txt (once)

Start the FastAPI server at http://localhost:8000

Step 3: Open the frontend

Double-click index.html to open it in your browser

If it doesn't connect, you can run a local server:

Open Command Prompt in the project folder

Run: python -m http.server 5500

Open: http://localhost:5500/index.html

💡 Notes

Make sure the backend is running before testing the frontend

You can edit rules.json to change password requirements (e.g., min length, required characters)

You only need to install dependencies once — the script will skip this step next time

🔄 Restarting the project after shutdown

Open the project folder

Run start_all.bat again

The virtual environment will activate and the server will launch