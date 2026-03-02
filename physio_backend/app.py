from flask import Flask, request, jsonify
import numpy as np
import joblib

app = Flask(__name__)

# Load trained model and scaler
model = joblib.load("physio_rf_model.joblib")
scaler = joblib.load("physio_scaler.joblib")


@app.route("/predict", methods=["POST"])
def predict():
    data = request.json

    # Expecting 42 precomputed features
    features = data.get("features")

    if not features:
        return jsonify({"prediction": "Invalid Data"})

    if len(features) != 42:
        return jsonify({"prediction": "Invalid Feature Length"})

    try:
        features = np.array(features).reshape(1, -1)

        # Scale
        features_scaled = scaler.transform(features)

        # Predict
        prediction = model.predict(features_scaled)[0]

        if prediction == 0:
            result = "Correct Exercise"
        else:
            result = "Incorrect Exercise"

        return jsonify({"prediction": result})

    except Exception as e:
        return jsonify({"prediction": "Error Processing Data"})


if __name__ == "__main__":
    app.run(host="0.0.0.0", port=5000, debug=True)
