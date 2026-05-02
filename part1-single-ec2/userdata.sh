#!/bin/bash

apt update -y
apt install -y python3-pip curl

# ---------- FIX NODE ----------
apt purge -y nodejs npm libnode-dev || true
curl -fsSL https://deb.nodesource.com/setup_20.x | bash -
apt install -y nodejs

# ---------- FLASK ----------
mkdir /home/ubuntu/flask
cd /home/ubuntu/flask

cat > app.py << 'EOF'
from flask import Flask, request, jsonify
app = Flask(__name__)

@app.route("/")
def home():
    return "Flask Running"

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

# ---------- EXPRESS ----------
cd /home/ubuntu
mkdir express
cd express

npm init -y
npm install express

# ---------- HTML FORM ----------
cat > index.html << 'EOF'
<!DOCTYPE html>
<html>
<body style="text-align:center;margin-top:100px;">

<h2>Submit Form</h2>

<form onsubmit="submitForm(event)">
    <input type="text" id="name" placeholder="Name" required><br><br>
    <input type="email" id="email" placeholder="Email" required><br><br>
    <button type="submit">Submit</button>
</form>

<p id="result"></p>

<script>
async function submitForm(e) {
    e.preventDefault();

    const res = await fetch("/submit", {
        method: "POST",
        headers: {"Content-Type": "application/json"},
        body: JSON.stringify({
            name: document.getElementById("name").value,
            email: document.getElementById("email").value
        })
    });

    const data = await res.json();
    document.getElementById("result").innerText = data.message;
}
</script>

</body>
</html>
EOF

# ---------- EXPRESS SERVER ----------
cat > index.js << 'EOF'
const express = require("express");
const path = require("path");

const app = express();

app.use(express.json());
app.use(express.static(__dirname));

app.get("/", (req, res) => {
    res.sendFile(path.join(__dirname, "index.html"));
});

app.post("/submit", async (req, res) => {
    try {
        const response = await fetch("http://localhost:5000/submit", {
            method: "POST",
            headers: { "Content-Type": "application/json" },
            body: JSON.stringify(req.body)
        });

        const data = await response.json();
        res.json(data);
    } catch (err) {
        res.status(500).json({ message: "Backend error" });
    }
});

app.listen(3000, "0.0.0.0");
EOF

nohup node index.js &

# ---------- FIX PERMISSIONS ----------
chown -R ubuntu:ubuntu /home/ubuntu
