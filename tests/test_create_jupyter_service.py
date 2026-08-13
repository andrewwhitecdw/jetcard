import os
import sys
import tempfile
import unittest

sys.path.insert(0, os.path.join(os.path.dirname(__file__), '..'))

from jetcard.create_jupyter_service import get_jupyter_service


class TestGetJupyterService(unittest.TestCase):
    def test_valid_directory(self):
        with tempfile.TemporaryDirectory() as tmpdir:
            result = get_jupyter_service(tmpdir)
            self.assertIn("WorkingDirectory=%s" % tmpdir, result)
            self.assertIn("[Unit]", result)

    def test_invalid_directory(self):
        invalid_path = "/tmp/definitely_not_a_valid_dir_for_jetcard_test"
        while os.path.exists(invalid_path):
            invalid_path += "_"
        with self.assertRaises(ValueError):
            get_jupyter_service(invalid_path)

    def test_invalid_path_type(self):
        with self.assertRaises(ValueError):
            get_jupyter_service("/tmp/not_a_dir_12345")

    def test_assertions_still_validated_under_optimized_mode(self):
        """Validation must still occur when Python runs with -O (assertions removed)."""
        invalid_path = "/tmp/definitely_not_a_valid_dir_for_jetcard_test_optimised"
        while os.path.exists(invalid_path):
            invalid_path += "_"
        with self.assertRaises(ValueError):
            get_jupyter_service(invalid_path)

