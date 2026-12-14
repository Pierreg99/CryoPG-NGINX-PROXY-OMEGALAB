import importlib.util
import json
import tempfile
import unittest
from pathlib import Path
spec = importlib.util.spec_from_file_location("security_gate", Path(__file__).resolve().parents[1] / "scripts/security-gate.py")
gate = importlib.util.module_from_spec(spec)
spec.loader.exec_module(gate)
class SecurityGateTests(unittest.TestCase):
    def test_clean_and_critical(self):
        with tempfile.TemporaryDirectory() as d:
            root = Path(d)
            for name in gate.EXPECTED:
                (root / (name + ".json")).write_text(json.dumps({"Results":[{"Vulnerabilities":[]}]}))
            self.assertEqual(gate.evaluate(root), 0)
            (root / "protocols.json").write_text(json.dumps({"Results":[{"Vulnerabilities":[{"Severity":"CRITICAL"}]}]}))
            self.assertEqual(gate.evaluate(root), 1)
    def test_missing(self):
        with tempfile.TemporaryDirectory() as d:
            with self.assertRaises(OSError):
                gate.evaluate(Path(d))
