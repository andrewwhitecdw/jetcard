import unittest.mock as mock

from jetcard import utils


def test_ip_address_propagates_keyboard_interrupt():
    with mock.patch.object(utils, 'network_interface_state', side_effect=KeyboardInterrupt):
        try:
            utils.ip_address('wlan0')
        except KeyboardInterrupt:
            return
    raise AssertionError('KeyboardInterrupt was swallowed by ip_address')


def test_network_interface_state_propagates_keyboard_interrupt():
    with mock.patch('builtins.open', side_effect=KeyboardInterrupt):
        try:
            utils.network_interface_state('wlan0')
        except KeyboardInterrupt:
            return
    raise AssertionError('KeyboardInterrupt was swallowed by network_interface_state')
