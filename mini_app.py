import os
import random
import re
from collections import defaultdict

from dotenv import load_dotenv
from fastapi import FastAPI
from fastapi.middleware.cors import CORSMiddleware
from starlette.responses import JSONResponse

load_dotenv()
app = FastAPI()

origins = ["*"]
app.add_middleware(
    CORSMiddleware,
    allow_origins=origins,
    allow_credentials=True,
    allow_methods=["*"],
    allow_headers=["*"],
)


def gen_sloop(filename="words.txt", min_len=2, max_len=5):
    with open(filename, "r", encoding="utf-8") as f:
        text = f.read().lower()
    words = re.findall(r"\b\w+\b", text)
    transitions = defaultdict(list)
    for w1, w2, w3 in zip(words, words[1:], words[2:]):
        transitions[(w1, w2)].append(w3)
    start = random.choice(list(transitions.keys()))
    sentence_len = random.randint(min_len, max_len)
    w1, w2 = start
    result = [w1, w2]
    for _ in range(sentence_len - 2):
        next_words = transitions.get((w1, w2))
        if not next_words:
            w1, w2 = random.choice(list(transitions.keys()))
        else:
            w3 = random.choice(next_words)
            result.append(w3)
            w1, w2 = w2, w3

    return " ".join(result).capitalize() + "."


@app.get("/")
def root():
    node_id_from_envs = os.getenv("INSTANCE_ID")
    try:
        sentence = gen_sloop()
    except Exception as e:
        return JSONResponse({"error": "File reading error"}, status_code=500)

    if node_id_from_envs:
        return JSONResponse(
            content={"node_id": node_id_from_envs, "message": sentence},
            status_code=200,
        )
    else:
        return JSONResponse(
            {"error": "INSTANCE_ID environment variable is not set"},
            status_code=500,
        )
