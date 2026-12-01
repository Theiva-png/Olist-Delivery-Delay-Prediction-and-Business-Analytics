import pandas as pd
from huggingface_hub import hf_hub_download

file_path = hf_hub_download(
    repo_id="samuelalex37/olist-delivery-risk-data",
    filename="olist_analytical.parquet",
    repo_type="dataset"
)

df = pd.read_parquet(file_path)

output_path = r"D:\Olist_ML_Project\data\olist_analytical.csv"

df.to_csv(output_path, index=False)

print("Dataset downloaded and converted!")
print("Dataset shape:", df.shape)
print("CSV saved at:", output_path)