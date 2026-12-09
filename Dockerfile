FROM python:3.11-slim

ENV PYTHONDONTWRITEBYTECODE=1
ENV PYTHONUNBUFFERED=1

WORKDIR /app

RUN apt-get update && apt-get install -y ca-certificates iputils-ping iproute2 nano less telnet procps curl openssh-client socat; \
    rm -rf /var/lib/apt/lists/*

COPY uscert_manager ./uscert_manager
COPY README.md LICENSE pyproject.toml ./
COPY ./docker/bin/ /usr/local/bin/

RUN pip install --upgrade . certbot; \
    ln -s /usr/local/bin/uscert-manager /usr/local/bin/run; \
    chmod +x /usr/local/bin/app-*; \
    chmod +x /usr/local/bin/uscert-manager-*

# /hooks is optional, mounted only when hooks are used, so it isn't declared and a removed hooks mount can't linger in a recreated container
VOLUME ["/config", "/certs", "/data", "/secrets"]

ENTRYPOINT ["app-entrypoint"]

CMD []