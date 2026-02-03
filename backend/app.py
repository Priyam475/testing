from flask import Flask, jsonify
from flask_cors import CORS

app = Flask(__name__)
CORS(app) # Vital for Part 2 (Separate Instances)

@app.route('/api/data')
def get_data():
    return jsonify({"message": "Hello from Flask Backend!", "status": "Success"})

if __name__ == '__main__':
    app.run(host='0.0.0.0', port=5000)