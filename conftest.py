"""Shared fixtures for command-line integration tests."""

import stat
from collections.abc import Callable
from pathlib import Path

from peppier import undent
from pytest import fixture


# TODO: Move mock_executable to peppier.
@fixture
def mock_executable(tmp_path: Path) -> Callable[[str, str], None]:
    """Write executable Bash stubs in the test's temporary directory."""

    def inner(name: str, body: str) -> None:
        path = tmp_path / name
        path.write_text(
            '#!/usr/bin/env bash\nset -o errexit -o nounset -o pipefail\n' + undent(body)
        )
        path.chmod(path.stat().st_mode | stat.S_IEXEC)

    return inner
