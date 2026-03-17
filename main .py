import os
from fastapi import FastAPI, Request
from fastapi.responses import HTMLResponse
import random

app = FastAPI()

@app.get("/", response_class=HTMLResponse)
async def get_home():
    # This looks for your index.html file in the same folder
    html_path = os.path.join(os.path.dirname(__file__), "index.html")
    with open(html_path, "r") as f:
        return f.read()

@app.get("/scan")
def scan_vitals():
    return {
        "heart_rate": f"{random.randint(75, 110)} BPM",
        "resilience": f"{random.randint(90, 99)}%",
        "thermal": f"{random.uniform(38.2, 38.9):.1f}°C"
    }
      
