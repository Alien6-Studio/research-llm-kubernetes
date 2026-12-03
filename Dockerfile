FROM python:3.12-slim-bookworm@sha256:44cf1793efa7c7a476bb0f2cff81443f4a072c90c1cb127e2924933daa3e8c64
ENV PYTHONDONTWRITEBYTECODE=1 PYTHONUNBUFFERED=1
WORKDIR /app
COPY service.py /app/service.py
COPY v2/__init__.py v2/network_policy.py /app/v2/
USER 65532:65532
EXPOSE 8080
ENTRYPOINT ["python", "-u", "/app/service.py"]
