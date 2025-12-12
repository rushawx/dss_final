import os
import requests
from datetime import datetime

import requests

TRINO_URL = "http://trino:8080/v1/statement"
HEADERS = {
    "X-Trino-User": "admin",
    "X-Trino-Catalog": "memory",
    "X-Trino-Schema": "dds",
}

def execute_sql(query: str):
    query = query.strip()
    if not query:
        return

    resp = requests.post(TRINO_URL, headers=HEADERS, data=query)
    resp.raise_for_status()
    result = resp.json()

    while "nextUri" in result:
        resp = requests.get(result["nextUri"])
        resp.raise_for_status()
        result = resp.json()

    if "error" in result:
        err = result["error"]
        raise RuntimeError(f"{err.get('message')} (errorType={err.get('errorType')})")

    return result


def execute_sql_file(file_path):
    with open(file_path, "r") as f: 
        queries = f.read().split(";")
    
    for q in queries:
        print(f"{datetime.now()} Executing {q}")
        result = execute_sql(q.strip())
        print(result)

if __name__ == "__main__":
    for file_path in os.listdir("scripts"):
        if file_path.endswith(".sql"):
            print(f"{datetime.now()} Executing {file_path}")
            execute_sql_file(os.path.join("scripts", file_path))
