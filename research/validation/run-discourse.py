"""Held-out group test for the BERT-family embedding + random forest branch."""

import hashlib
import json
import re
from pathlib import Path

import numpy as np
import onnxruntime as ort
import pandas as pd
from sklearn.ensemble import RandomForestClassifier
from sklearn.metrics import f1_score, precision_recall_fscore_support
from sklearn.model_selection import GroupShuffleSplit
from tokenizers import Tokenizer


base = Path(__file__).resolve().parent
data = base / ".data"
labels = ["Agree", "Disagree", "Moderation", "Reasoning", "Solution"]
corpus = data / "deli/delitoolkit-main/delitoolkit/delidata_corpus"
files = sorted(p for p in corpus.iterdir() if p.is_file() and re.fullmatch(r"[a-f0-9-]{36}", p.name))
frames = [
    pd.read_csv(file, sep="\t", usecols=["group_id", "message_id", "clean_text", "annotation_target"],
                quoting=3, on_bad_lines="error")
    for file in files
]
frame = pd.concat(frames, ignore_index=True)
frame = frame[frame.annotation_target.isin(labels)].dropna(subset=["clean_text"])
frame = frame.drop_duplicates("message_id").reset_index(drop=True)
assert len(files) == frame.group_id.nunique() == 500
split = GroupShuffleSplit(n_splits=1, test_size=.25, random_state=20261113)
train, test = next(split.split(frame, groups=frame.group_id))
assert set(frame.group_id.iloc[train]).isdisjoint(frame.group_id.iloc[test])

model_file = data / "model_quantized.onnx"
tokenizer_file = data / "tokenizer.json"
tokenizer = Tokenizer.from_file(str(tokenizer_file))
tokenizer.enable_truncation(max_length=128)
tokenizer.enable_padding()
options = ort.SessionOptions()
options.intra_op_num_threads = 4
session = ort.InferenceSession(str(model_file), options, providers=["CPUExecutionProvider"])
names = {item.name for item in session.get_inputs()}
embeddings = []
for start in range(0, len(frame), 48):
    encoded = tokenizer.encode_batch(frame.clean_text.iloc[start:start + 48].tolist())
    mask = np.array([item.attention_mask for item in encoded], dtype=np.int64)
    inputs = {
        "input_ids": np.array([item.ids for item in encoded], dtype=np.int64),
        "attention_mask": mask,
        "token_type_ids": np.array([item.type_ids for item in encoded], dtype=np.int64),
    }
    hidden = session.run(None, {key: value for key, value in inputs.items() if key in names})[0]
    embeddings.append((hidden * mask[:, :, None]).sum(axis=1) / mask.sum(axis=1)[:, None])
vectors = np.concatenate(embeddings)
assert vectors.shape == (len(frame), 384) and np.isfinite(vectors).all()

model = RandomForestClassifier(n_estimators=120, class_weight="balanced", random_state=20261113, n_jobs=1)
target = frame.annotation_target
model.fit(vectors[train], target.iloc[train])
predicted = model.predict(vectors[test])
majority = [target.iloc[train].mode()[0]] * len(test)
metrics = precision_recall_fscore_support(target.iloc[test], predicted, labels=labels, zero_division=0)
result = {
    "skill": "la-automated-coding",
    "corpus_files_used": len(files),
    "train_groups": int(frame.group_id.iloc[train].nunique()),
    "test_groups": int(frame.group_id.iloc[test].nunique()),
    "test_utterances": len(test),
    "macro_f1": f1_score(target.iloc[test], predicted, labels=labels, average="macro", zero_division=0),
    "majority_macro_f1": f1_score(target.iloc[test], majority, labels=labels, average="macro", zero_division=0),
    "model_sha256": hashlib.sha256(model_file.read_bytes()).hexdigest(),
    "tokenizer_sha256": hashlib.sha256(tokenizer_file.read_bytes()).hexdigest(),
    "group_files": [p.name for p in files],
    "classes": {
        label: {key: float(value) for key, value in zip(["precision", "recall", "f1", "n"], scores)}
        for label, scores in zip(labels, zip(*metrics))
    },
}
assert sum(v["n"] for v in result["classes"].values()) == len(test)
(base / "discourse-results.json").write_text(json.dumps(result, indent=2), encoding="utf-8")
print(json.dumps({k: v for k, v in result.items() if k != "group_files"}, indent=2))
