import joblib
import numpy as np

# load model and scaler
model = joblib.load("physio_rf_model.joblib")
scaler = joblib.load("physio_scaler.joblib")

# create fake sample with SAME 42 features
sample = np.random.rand(1, 42)

# scale + predict
sample_scaled = scaler.transform(sample)
prediction = model.predict(sample_scaled)

print("Prediction from model:", prediction)
