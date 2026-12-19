FROM python:3.14-slim@sha256:ad4308641c214dd1e98c87ff6cc8e1454c4510d75a2ca9ad6669ae86e5dd558a

WORKDIR /app

RUN pip install --no-cache-dir uv

COPY pyproject.toml uv.lock README.md ./
COPY src ./src

RUN uv sync --frozen --no-dev

EXPOSE 8005

CMD ["uv", "run", "music-assistant-mcp"]
