import unittest
from omega.__main__ import audit, generate

class CLITest(unittest.TestCase):
    def test_valid(self):
        self.assertIn("http://backend-a:8080/", generate("backend-a", 8080))
    def test_injection(self):
        for host in ["a;return 200", "a\ninclude x", "../x", "", "a..b", "-a"]:
            with self.subTest(host=host), self.assertRaises(ValueError):
                generate(host, 80)
    def test_invalid_port(self):
        for port in [0, -1, 65536, True, 1.5]:
            with self.subTest(port=port), self.assertRaises(ValueError):
                generate("backend", port)
    def test_audit_missing(self):
        self.assertIn("Hide version tokens", audit("# server_tokens off"))
    def test_audit_markers(self):
        self.assertEqual(audit("server_tokens off; limit_req_zone x; client_max_body_size 1m; proxy_read_timeout 15s; X-Content-Type-Options"), [])
