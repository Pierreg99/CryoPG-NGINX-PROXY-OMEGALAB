import unittest
from monitoring.exporter import parse
class ExporterTests(unittest.TestCase):
    def test_metrics(self):
        data = parse("Active connections: 2\nserver accepts handled requests\n 4 4 12\nReading: 0 Writing: 1 Waiting: 1\n")
        self.assertIn("omega_nginx_http_requests_total 12\n", data)
        self.assertIn("omega_nginx_connections_active 2\n", data)
    def test_invalid(self):
        with self.assertRaises(ValueError):
            parse("bad")
