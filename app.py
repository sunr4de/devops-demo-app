import os
from fastapi import FastAPI, HTTPException
from prometheus_fastapi_instrumentator import Instrumentator

app = FastAPI()
Instrumentator().instrument(app).expose(app)

APP_VERSION = os.getenv("APP_VERSION", "0.1.0")
FAIL_MODE = os.getenv("FAIL_MODE", "false").lower() == "true"

@app.get("/")
def root():
    if FAIL_MODE:
        raise HTTPException(status_code=500, detail="Simulated database timeout")
    return {"service": "devops-demo", "version": APP_VERSION}

@app.get("/health")
def health():
    return {"status": "ok"}
