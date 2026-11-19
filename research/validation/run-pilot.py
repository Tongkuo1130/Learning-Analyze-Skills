"""Run a bounded usability pilot against the archived datasets."""

import gzip
import json
import math
import re
import sys
from collections import Counter
from io import BytesIO
from itertools import groupby, pairwise
from pathlib import Path
from statistics import correlation, linear_regression, mean
from struct import unpack

import numpy as np
import pandas as pd


MATERIALS = Path(__file__).resolve().parents[1] / "materials"


def material(filename):
    paths = list(MATERIALS.rglob(filename))
    if len(paths) != 1:
        raise ValueError(f"Expected exactly one archived {filename}, found {len(paths)}")
    return paths[0]


def group_regulation_sequences():
    """Read the character-only data frame in this RDX3 archive."""
    file = BytesIO(gzip.decompress(material("group_regulation.rda").read_bytes()))

    def integer():
        return unpack(">i", file.read(4))[0]

    def expect(value):
        if integer() != value:
            raise ValueError("Unexpected RDX3 object layout")

    def string():
        if integer() & 255 != 9:
            raise ValueError("Expected an RDX3 character value")
        length = integer()
        if length == -1:
            return None
        return file.read(length).decode("utf-8")

    if file.read(7) != b"RDX3\nX\n":
        raise ValueError("Expected an RDX3 XDR archive")
    expect(3)
    file.read(8)  # Writer and minimum reader versions.
    if file.read(integer()) != b"UTF-8":
        raise ValueError("Expected UTF-8")
    expect(1026)  # Tagged list cell.
    expect(1)  # Object-name symbol.
    if string() != "group_regulation":
        raise ValueError("Unexpected object name")
    expect(787)  # Data frame list with attributes.
    expect(26)
    columns = []
    for _ in range(26):
        expect(16)  # Character vector.
        expect(2000)
        columns.append([string() for _ in range(2000)])
    return list(zip(*columns, strict=True))


def transition_counts(sequences):
    return Counter(
        (source, target)
        for sequence in sequences
        for source, target in pairwise(sequence)
        if source is not None and target is not None
    )


def check_published_transitions(counts, row_totals, states, starts, sequence_count, filename, heading):
    source = material(filename).read_text(encoding="utf-8")
    table, initial = source.split(heading, 1)[1].split("Initial Probabilities", 1)
    displayed_rows = [row.split() for row in table.splitlines() if re.match(r"^[a-z]+\s+[0-9]", row)]
    assert len(displayed_rows) == 3
    for source_state, *weights in displayed_rows:
        for target, displayed in zip(states, weights, strict=True):
            count = counts[source_state, target]
            if heading == "Transition Frequency Matrix":
                assert count == int(displayed), (source_state, target, count, displayed)
            else:
                assert_rounded(count / row_totals[source_state], displayed)
    initial_rows = [line.split() for line in initial.splitlines() if line.strip()][:2]
    assert initial_rows[0] == states
    for state, displayed in zip(states, initial_rows[1], strict=True):
        assert_rounded(starts[state] / sequence_count, displayed)
    return len(displayed_rows) * len(states)


def assert_rounded(value, displayed):
    tolerance = 0.5 * 10 ** -len(displayed.partition(".")[2])
    assert abs(value - float(displayed)) <= tolerance + 1e-12, (value, displayed)


def transition_pilot():
    fixture = [["a", "a", "b"], ["a", None, "c"], ["b", "a", "b"]]
    assert transition_counts(fixture) == {("a", "a"): 1, ("a", "b"): 2, ("b", "a"): 1}
    sequences = group_regulation_sequences()
    states = sorted({state for row in sequences for state in row if state is not None})
    counts = transition_counts(sequences)
    starts = Counter(row[0] for row in sequences if row[0] is not None)
    row_totals = {state: sum(counts[state, target] for target in states) for state in states}
    assert sum(starts.values()) == len(sequences)
    checks = {}
    for filename, heading in (
        ("ch15-tna.md", "Transition Probability Matrix"),
        ("ch16-ftna.md", "Transition Frequency Matrix"),
    ):
        checks[heading] = check_published_transitions(
            counts, row_totals, states, starts, len(sequences), filename, heading
        )
    return {
        "sequences": len(sequences),
        "transitions": sum(counts.values()),
        "states": states,
        "published_cells_checked": checks,
        "published_initial_probabilities_checked_per_chapter": len(states),
        "adapt_to_consensus_count": counts["adapt", "consensus"],
        "adapt_to_consensus_probability": counts["adapt", "consensus"] / row_totals["adapt"],
        "frequency_matrix": [[counts[source, target] for target in states] for source in states],
        "probability_matrix": [
            [counts[source, target] / row_totals[source] if row_totals[source] else None for target in states]
            for source in states
        ],
    }


def embedded(data, dimension, delay):
    length = len(data) - (dimension - 1) * delay
    if length < 2:
        raise ValueError("Need at least two embedded points")
    return np.concatenate([data[lag * delay : lag * delay + length] for lag in range(dimension)], axis=1)


def recurrence(data, radius, other=None):
    self_recurrence = other is None
    other = data if self_recurrence else other
    matrix = np.linalg.norm(data[:, None] - other[None, :], axis=2) <= radius
    eligible = matrix.size
    if self_recurrence:
        np.fill_diagonal(matrix, False)
        eligible -= len(data)
    return matrix, eligible


def recurrence_metrics(matrix, eligible):
    def runs(vectors):
        return [sum(1 for _ in run) for vector in vectors for is_match, run in groupby(vector) if is_match]

    offsets = range(1 - matrix.shape[0], matrix.shape[1])
    diagonals = [length for length in runs(matrix.diagonal(k) for k in offsets) if length >= 2]
    verticals = [length for length in runs(matrix.T) if length >= 2]
    matches = int(matrix.sum())
    return {
        "RR_percent": 100 * matches / eligible,
        "DET_percent": 100 * sum(diagonals) / matches if matches else None,
        "LAM_percent": 100 * sum(verticals) / matches if matches else None,
        "mean_diagonal": mean(diagonals) if diagonals else None,
    }


def recurrence_pilot():
    single = np.array([[0], [3], [0], [3], [8]])
    joint = np.array([[0, 0], [3, 0], [0, 0], [3, 0], [0, 3]])
    for data in (single, joint):
        metrics = recurrence_metrics(*recurrence(data, 0))
        assert metrics == {"RR_percent": 20, "DET_percent": 100, "LAM_percent": 0, "mean_diagonal": 2}
    lag = np.array([[0], [1], [2]])
    shifted = np.array([[-1], [0], [1], [2]])
    matrix, eligible = recurrence(lag, 0, shifted)
    assert np.argwhere(matrix).tolist() == [[0, 1], [1, 2], [2, 3]]
    assert recurrence_metrics(matrix, eligible)["RR_percent"] == 25
    twice = embedded(joint, 2, 1)
    assert twice.shape == (4, 4)
    assert np.argwhere(recurrence(twice, 0)[0]).tolist() == [[0, 2], [2, 0]]

    frame = pd.read_excel(material("Motivation.xlsx"))
    assert frame["Week"].tolist() == list(range(1, 112))
    series = frame[["Ce", "Bs", "Ts"]]
    assert not series.isna().any().any()
    standardized = ((series - series.mean()) / series.std(ddof=1)).to_numpy()
    matrix, eligible = recurrence(standardized, 0.75)
    independent = np.array([
        [i != j and math.dist(row, other) <= 0.75 for j, other in enumerate(standardized)]
        for i, row in enumerate(standardized)
    ])
    assert np.array_equal(matrix, independent)
    assert np.array_equal(matrix, matrix.T)
    return {
        "source": "Motivation.xlsx",
        "weeks": len(frame),
        "RQA_Ce_radius_0.75": recurrence_metrics(*recurrence(standardized[:, :1], 0.75)),
        "CRQA_Ce_Bs_radius_0.75": recurrence_metrics(
            *recurrence(standardized[:, :1], 0.75, standardized[:, 1:2])
        ),
        "MdRQA_radius_sensitivity": {
            str(radius): recurrence_metrics(*recurrence(standardized, radius)) for radius in (0.5, 0.75, 1.0)
        },
        "MdRQA_independent_matrix_cells_checked": matrix.size,
    }


def whittle_pilot():
    frame = pd.read_excel(material("Motivation.xlsx"))
    score = frame.Ce * frame.Bs - frame.Ts * (1 - frame.Ce)
    values = ((score - score.mean()) / score.std(ddof=1)).to_numpy()
    n = len(values)
    grid = np.linspace(0, 1, 10001)

    def estimate(series, frequencies):
        # Preserve the chapter's original-N frequency convention in both branches.
        bins = np.arange(1, frequencies + 1)
        periodogram = np.abs(np.fft.fft(series)[bins]) ** 2 / (np.pi * n)
        base = 2 * np.sin(np.pi * bins / n)
        spectrum = base[None, :] ** (1 - 2 * grid[:, None]) / (2 * np.pi)
        scaled = spectrum * (periodogram.sum() / spectrum.sum(axis=1))[:, None]
        objective = -2 / len(series) * (np.log(scaled) + periodogram / scaled).sum(axis=1)
        return float(grid[np.argmax(objective)])

    initial_alpha = estimate(values, (n - 1) // 2)
    assert initial_alpha >= 0.9999
    alpha = 1 + estimate(np.diff(values), (n - 2) // 2)
    chapter = material("ch21-mle.md").read_text(encoding="utf-8")
    published_alpha = float(re.search(r"^\[1\] (1\.000066)$", chapter, re.MULTILINE).group(1))
    assert abs(alpha - published_alpha) < 0.0001
    return {
        "weeks": n,
        "first_fit_alpha": initial_alpha,
        "alpha_after_differencing": alpha,
        "chapter_alpha": published_alpha,
        "comparison_tolerance": 0.0001,
    }


def statistics_pilot():
    frame = pd.read_csv(material("lms.csv"))
    grade = frame["Final_Grade"]
    days = frame["Active_Days"]
    assert not frame.isna().any().any()
    fit = np.linalg.lstsq(np.column_stack((np.ones(len(days)), days)), grade, rcond=None)[0]
    reference = linear_regression(days, grade)
    np.testing.assert_allclose(fit, [reference.intercept, reference.slope])
    corr = float(np.corrcoef(days, grade)[0, 1])
    assert math.isclose(corr, correlation(days, grade))
    assert math.isclose(grade.mean(), mean(grade))
    return {
        "source": "lms.csv",
        "rows": len(frame),
        "missing_cells": int(frame.isna().sum().sum()),
        "grade_mean": float(grade.mean()),
        "grade_sd": float(grade.std(ddof=1)),
        "active_days_grade_pearson_r": corr,
        "ols_grade_on_active_days_intercept": float(fit[0]),
        "ols_grade_on_active_days_slope": float(fit[1]),
    }


if __name__ == "__main__":
    print(json.dumps({
        "environment": {"python": sys.version.split()[0], "numpy": np.__version__, "pandas": pd.__version__},
        "transitions": transition_pilot(),
        "recurrence": recurrence_pilot(),
        "whittle": whittle_pilot(),
        "statistics": statistics_pilot(),
    }, indent=2, allow_nan=False))
