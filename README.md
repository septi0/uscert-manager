# UsCert-Manager

## Description

**UsCert-Manager** is a simple certificate manager based on certbot and openssl. It is designed to manage let's encrypt or self-signed certificates for multiple domains and subdomains.

## Features

- Manage multiple domains and subdomains
- Generate and renew let's encrypt certificates
- Generate self-signed certificates

## Software requirements

- Python 3.9 or newer
- openssl
- certbot, installed with UsCert-Manager below

On Debian or Ubuntu: `apt install python3-venv openssl`.

## Installation

```
python3 -m venv /opt/uscert-manager
/opt/uscert-manager/bin/pip install certbot git+https://github.com/septi0/uscert-manager.git@v1.1.0
ln -s /opt/uscert-manager/bin/uscert-manager /usr/local/bin/uscert-manager
```

## Usage

```
uscert-manager --bin-path /opt/uscert-manager/bin <parameters>
```

`--bin-path` makes certbot, and the certbot plugins UsCert-Manager installs, come from the virtualenv.

Check "Command line arguments" section for more information about the available parameters.

## Command line arguments

```
uscert-manager [-h] [--config-dir CONFIG_DIR] [--certs-dir CERTS_DIR] [--data-dir DATA_DIR] [--hooks-dir HOOKS_DIR] [--log LOG_FILE] [--log-level {DEBUG,INFO,WARNING,ERROR,CRITICAL}] [--bin-path BIN_PATH] [--version]

A simple certificate manager based on certbot and openssl

options:
  -h, --help            show this help message and exit
  --config-dir CONFIG_DIR
                        Config file(s) directory
  --certs-dir CERTS_DIR
                        Certs directory
  --data-dir DATA_DIR   Data directory
  --hooks-dir HOOKS_DIR
                        Hooks directory
  --log LOG_FILE        Log file where to write logs
  --log-level {DEBUG,INFO,WARNING,ERROR,CRITICAL}
                        Log level
  --bin-path BIN_PATH   Path to binaries
  --version             show program's version number and exit

```

## Configuration file

Create `/etc/opt/uscert-manager/config.conf` from `config.sample.conf` and adjust the values to your needs. `/etc/uscert-manager/config.conf` and `~/.config/uscert-manager/config.conf` are also read, or pass another folder with `--config-dir`.

## Data

Certificates are kept in `/var/opt/uscert-manager/certs` and the rest of the state in `/var/opt/uscert-manager/data`, unless `--certs-dir` or `--data-dir` is given.

## Systemd service

To run UsCert-Manager as a service, have it start on boot and restart on failure, copy [uscert-manager.sample.service](uscert-manager.sample.service) to `/etc/systemd/system/uscert-manager.service`, then:

```
systemctl daemon-reload
systemctl enable --now uscert-manager
```

## Disclaimer

This software is provided as is, without any warranty. Use at your own risk. The author is not responsible for any damage caused by this software.

## License

This software is licensed under the GNU GPL v3 or later. See the LICENSE file for more information.