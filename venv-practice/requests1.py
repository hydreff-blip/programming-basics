import requests

url = "https://rest.ensembl.org/lookup/symbol/homo_sapiens/BRCA2"
response = requests.get(url, headers={"Content-Type": "application/json"})
response.raise_for_status()      # stop with an error if something went wrong

gene = response.json()           # JSON → dictionary
print(gene["display_name"], gene["seq_region_name"])
print("Length:", gene["end"] - gene["start"] + 1, "bp")