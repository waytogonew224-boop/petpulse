# 1. Use a lightweight Python image
FROM python:3.9-slim

# 2. Set the folder where code will live inside the container
WORKDIR /app

# 3. Copy your requirements file first (to speed up builds)
# Ensure this file is named exactly: requirements.txt
COPY requirements.txt .

# 4. Install your Python "ingredients"
RUN pip install --no-cache-dir -r requirements.txt

# 5. Copy everything else from your folder into the container
COPY . .

# 6. The Start Command
# "main:app" tells the server: Look in main.py for the variable 'app'
# Use port 80 or 10000 (Render's default)
CMD ["uvicorn", "main:app", "--host", "0.0.0.0", "--port", "80"]
