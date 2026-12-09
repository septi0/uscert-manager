# Changelog

User-visible changes per release. Read the "Upgrading" notes before updating a running setup.

## 1.1.0

Upgrading:

- Packaging moved to `pyproject.toml` and the version lives in `uscert_manager/info.py`. `python setup.py install` no longer works: install with pip into a virtualenv as the README shows.
- The sample systemd service runs `/opt/uscert-manager/bin/uscert-manager --bin-path /opt/uscert-manager/bin`, the virtualenv the README installs. Update an installed unit from it.
