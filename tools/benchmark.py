"""Small sequential benchmark against the fixed local lab."""
import statistics
import time
from urllib.request import urlopen
samples = []
for _ in range(20):
    start = time.perf_counter()
    with urlopen("http://127.0.0.1:8080/healthz", timeout=3) as response:
        if response.status != 200:
            raise RuntimeError("Unexpected status")
        response.read()
    samples.append((time.perf_counter() - start) * 1000)
print(f"n={len(samples)} median={statistics.median(samples):.2f}ms max={max(samples):.2f}ms")
