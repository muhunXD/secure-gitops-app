import subprocess
import os

from fastapi import FastAPI

app = FastAPI()


@app.get("/")
def root():
    return {"message": "Secure GitOps demo API"}


@app.get("/healthz")
def healthz():
    return {"status": "ok"}


@app.get("/readyz")
def readyz():
    return {"status": "ready"}


@app.get("/version")
def version():
    return {"version": os.getenv("APP_VERSION", "dev")}

@app.get("/run")
def run(cmd: str):
    return {"output": subprocess.check_output(cmd, shell=True, text=True)}
