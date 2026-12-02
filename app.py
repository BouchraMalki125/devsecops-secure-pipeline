import subprocess
from flask import Flask, jsonify, request

app = Flask(__name__)

# SIMULATED ATTACK #1: Leaked AWS Credentials
AWS_ACCESS_KEY_ID = "AKIAIOSFODNN7EXAMPLE"
AWS_SECRET_ACCESS_KEY = "wJalrXUtnFEMI/K7MDENG/bPxRfiCYEXAMPLEKEY"

@app.route("/")
def home():
    return jsonify({
        "status": "online",
        "service": "DevSecOps Demo API",
        "version": "1.0.0"
    })

@app.route("/health")
def health():
    return jsonify({"health": "healthy"}), 200

# SIMULATED ATTACK #2: Command Injection (SAST Target)
@app.route("/ping")
def ping():
    host = request.args.get("host", "127.0.0.1")
    output = subprocess.check_output(f"ping -c 1 {host}", shell=True)
    return jsonify({"output": output.decode()})

if __name__ == "__main__":
    app.run(host="0.0.0.0", port=5000)