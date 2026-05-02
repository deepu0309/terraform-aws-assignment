#!/bin/bash

apt update -y
apt install -y curl

# Node install
curl -fsSL https://deb.nodesource.com/setup_20.x | bash -
apt install -y nodejs

mkdir /home/ubuntu/express
cd /home/ubuntu/express

npm init -y
npm install express

# FORM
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

# SERVER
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
    const response = await fetch("http://FLASK_PRIVATE_IP:5000/submit", {
        method: "POST",
        headers: {"Content-Type": "application/json"},
        body: JSON.stringify(req.body)
    });

    const data = await response.json();
    res.json(data);
});

app.listen(3000, "0.0.0.0");
EOF

nohup node index.js &

chown -R ubuntu:ubuntu /home/ubuntu
