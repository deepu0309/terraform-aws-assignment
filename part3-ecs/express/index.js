const express = require("express");
const path = require("path");

const app = express();

app.use(express.json());
app.use(express.static(__dirname));

app.get("/", (req, res) => {
    res.sendFile(path.join(__dirname, "index.html"));
});

// SAME TASK → localhost works
app.post("/submit", async (req, res) => {
    try {
        const response = await fetch("http://localhost:5000/submit", {
            method: "POST",
            headers: {"Content-Type": "application/json"},
            body: JSON.stringify(req.body)
        });

        const data = await response.json();
        res.json(data);
    } catch {
        res.status(500).json({ message: "Backend error" });
    }
});

app.listen(3000, "0.0.0.0");
