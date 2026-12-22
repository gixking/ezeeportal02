from pathlib import Path
import sys

TARGET = Path("backend/tests/test_ai2_3_resources.py")

CONTENT = """import asyncio

import pytest

from ezee_portal import resource_intel as res
from ezee_portal import runtime_adapters as rt
from ezee_portal.database import init_database

GB = 1024 ** 3


@pytest.fixture(autouse=True)
def machine(monkeypatch):
    init_database()
    res.release("t")
    res.release("llama.cpp")

    async def measure():
        return {"free_ram_mb": 8000.0, "free_vram_mb": None, "gpus": []}

    monkeypatch.setattr(res, "measure", measure)


def test_a_reservation_blocks_a_second_load_until_released():
    assert asyncio.run(res.reserve("t", 4 * GB))["verdict"] == "fits_ram_only"
    assert asyncio.run(res.reserve("t", 4 * GB))["verdict"] == "does_not_fit"
    res.release("t")
    assert res.reservations() == []


def test_too_big_is_refused_and_a_crash_releases(monkeypatch):
    class CrashesDuringStartup:
        def __init__(self, *args, **kwargs):
            self.poll_calls = 0

        def poll(self):
            self.poll_calls += 1
            # First poll reports alive; the process exits during health checking.
            return None if self.poll_calls == 1 else 1

    monkeypatch.setattr(rt.subprocess, "Popen", CrashesDuringStartup)
    monkeypatch.setattr(rt.LlamaCppAdapter, "binary", lambda self: "llama-server")
    model = {"format": "gguf", "status": "ok", "path": "m.gguf", "size": 100 * GB}
    adapter = rt.LlamaCppAdapter()

    # An oversized model must be refused without creating a reservation.
    with pytest.raises(rt.RuntimeProblem, match="refused"):
        asyncio.run(adapter.start(model))
    assert res.reservations() == []

    # A process that crashes during startup must release its reservation.
    with pytest.raises(rt.RuntimeProblem, match="exited before becoming healthy"):
        asyncio.run(adapter.start({**model, "size": GB}))
    assert adapter.process is None
    assert res.reservations() == []
"""

def main():
    if not TARGET.parent.is_dir():
        raise SystemExit(
            "Cannot find backend/tests. Extract this ZIP and run the script "
            "from the EZEE PORTAL project root."
        )
    TARGET.write_text(CONTENT, encoding="utf-8", newline="\n")
    print(f"RESTORED {TARGET}")
    print("Restored 2 focused AI2.3 tests.")

if __name__ == "__main__":
    main()
