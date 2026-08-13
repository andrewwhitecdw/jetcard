import unittest
from unittest.mock import mock_open, patch
from jetcard.utils import network_interface_state


class TestNetworkInterfaceState(unittest.TestCase):
    def test_trailing_newline_is_stripped(self):
        m = mock_open(read_data='up\n')
        with patch('builtins.open', m):
            self.assertEqual(network_interface_state('wlan0'), 'up')

    def test_down_value_with_newline(self):
        m = mock_open(read_data='down\n')
        with patch('builtins.open', m):
            self.assertEqual(network_interface_state('eth0'), 'down')

    def test_missing_interface_defaults_to_down(self):
        with patch('builtins.open', side_effect=FileNotFoundError):
            self.assertEqual(network_interface_state('missing0'), 'down')


if __name__ == '__main__':
