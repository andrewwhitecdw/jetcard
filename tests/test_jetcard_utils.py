import jetcard.utils as utils
from unittest.mock import patch


def test_notebooks_dir_uses_jetcard_package():
    with patch('pkg_resources.resource_filename') as mock_resource:
        mock_resource.return_value = '/path/to/jetcard/notebooks'
        result = utils.notebooks_dir()
        mock_resource.assert_called_once_with('jetcard', 'notebooks')
