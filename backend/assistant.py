
from flask import Flask, request, jsonify
from flask_cors import CORS
import os

app = Flask(__name__)
CORS(app)

@app.route("/", methods=["GET"])
def home():
    return jsonify({
        "name": "NXTR AQL",
        "status": "online",
        "message": "عَقل جاهز لاستقبال الطلبات"
    })

@app.route("/chat", methods=["POST"])
def chat():
    data = request.get_json(silent=True) or {}
    message = data.get("message", "").strip()

    if not message:
        return jsonify({"error": "الرسالة فارغة"}), 400

    return jsonify({
        "reply": "وصلت رسالتك: " + message,
        "assistant": "NXTR AQL"
    })

if __name__ == "__main__":
    app.run(host="0.0.0.0", port=5000)
