#!/bin/bash

apt update -y
apt install -y python3-pip

mkdir /home/ubuntu/flask
cd /home/ubuntu/flask

cat > app.py << 'EOF'
from flask import Flask, request, jsonify
app = Flask(__name__)

@app.route("/submit", methods=["POST"])
def submit():
    data = request.json
    return jsonify({
        "message": f"Hello {data['name']} ({data['email']}) from Flask!"
    })

app.run(host="0.0.0.0", port=5000)
EOF

pip3 install flask
nohup python3 app.py &

chown -R ubuntu:ubuntu /home/ubuntu
