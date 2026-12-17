from flask import Flask, jsonify
import os

app = Flask(__name__)

VERSION = os.getenv("VERSION", "0.2.0")
SHOW_FLOOR = os.getenv("SHOW_FLOOR", "false").lower() == "true"

@app.get("/health")
def health():
    return jsonify(status="ok", version=VERSION)

@app.get("/seats")
def seats():
    data = [
        {"id": 1, "available": True},
        {"id": 2, "available": True},
        {"id": 3, "available": False},
    ]

    if SHOW_FLOOR:
        for seat in data:
            seat["floor"] = 1

    return jsonify(data)

if __name__ == "__main__":
    app.run(host="0.0.0.0", port=5000)
