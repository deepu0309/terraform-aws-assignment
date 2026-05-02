from flask import Flask, request, jsonify
app = Flask(__name__)

@app.route("/submit", methods=["POST"])
def submit():
    data = request.json
    return jsonify({
        "message": f"Hello {data['name']} ({data['email']}) from Flask (ECS)!"
    })

app.run(host="0.0.0.0", port=5000)
