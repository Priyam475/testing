#!/bin/bash

# 1. Update and Install System Dependencies
sudo apt-get update -y
sudo apt-get install -y python3-pip python3-venv nodejs npm git

# 2. Define Variables (Update these to match your repo!)
REPO_URL="https://github.com/Priyam475/testing.git"
APP_DIR="/home/ubuntu/my-app"

# 3. Clone your code
git clone $REPO_URL $APP_DIR
cd $APP_DIR

# --- SETUP BACKEND ---
# Assuming your backend is in a folder named 'backend'
cd $APP_DIR/backend
# Create a virtual environment (optional but recommended)
python3 -m venv venv
source venv/bin/activate
# Install your specific requirements
pip install -r requirements.txt
# Run your Flask app (Make sure it listens on 0.0.0.0:5000)
nohup python3 app.py > flask.log 2>&1 &
deactivate

# --- SETUP FRONTEND ---
# Assuming your frontend is in a folder named 'frontend'
cd $APP_DIR/frontend
npm install
# Run your Express app (Make sure it listens on 0.0.0.0:3000)
nohup npm start > express.log 2>&1 &