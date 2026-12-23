FROM python:3.15-alpine@sha256:13776e2caf0d34b5e76aedb7cec8682d4912b694e2cfda15ec7391124c1d211b

RUN apk add --no-cache 'krb5-libs=1.22.3-r0' \
    && python -m pip uninstall --yes --no-input pip \
    && rm -rf /root/.cache /usr/local/lib/python3*/ensurepip/_bundled \
    && ! python -m pip --version 2>/dev/null

WORKDIR /app

COPY src /app/src

USER 10001:10001

ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1 \
    PORT=8080

EXPOSE 8080

CMD ["python", "-m", "src.service"]
