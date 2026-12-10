FROM python:3.13-alpine3.24@sha256:9ef1a599f863231c3d91e941389bfdc4a2d6070557243d54df1a4e57015b960e
RUN apk add --no-cache krb5-libs=1.22.3-r0 zlib=1.4-r0
WORKDIR /app
COPY requirements.lock .
RUN pip install --no-cache-dir --require-hashes --only-binary=:all: -r requirements.lock && python -m pip uninstall -y pip
COPY app.py .
COPY serve_dashboard_socket.py .
COPY static ./static
COPY services/private-fitness-mcp/fitness ./fitness
ENV PYTHONDONTWRITEBYTECODE=1 PYTHONUNBUFFERED=1
USER 1000:1000
EXPOSE 8787
CMD ["uvicorn","app:app","--host","0.0.0.0","--port","8787","--no-access-log","--log-level","critical","--no-proxy-headers"]
