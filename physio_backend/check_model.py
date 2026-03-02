import joblib

model = joblib.load("physio_rf_model.joblib")
print("Feature count expected by model:", model.n_features_in_)
print("Classes:", model.classes_)