FROM python:3.12-slim
WORKDIR /app
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt
COPY godex godex
COPY data data
COPY tools tools
ENV DEX_HOST=0.0.0.0 DEX_PORT=8782 DEX_DATA_DIR=/var/dex DEX_SPRITES_DIR=/sprites PYTHONUNBUFFERED=1
# init is safe to repeat: it creates the database once and reloads the catalogue
CMD ["sh", "-c", "python -m godex.cli init && exec python -m godex.serve"]
