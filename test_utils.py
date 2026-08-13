import unittest
from unittest.mock import mock_open, patch

from jetcard.utils import ip_address, network_interface_state


class TestNetworkInterfaceState(unittest.TestCase):
    def test_trailing_newline_is_stripped(self):
        m = mock_open(read_data='down\n')
        with patch('builtins.open', m):
            self.assertEqual(network_interface_state('wlan0'), 'down')
        m.assert_called_once_with('/sys/class/net/wlan0/operstate', 'r')

    def test_ip_address_returns_none_when_interface_down(self):
        with patch('jetcard.utils.network_interface_state', return_value='down'):
            self.assertIsNone(ip_address('wlan0'))

