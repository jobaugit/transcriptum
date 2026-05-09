FROM python:3.11-slim

# System libs required by PyMuPDF and Pillow
RUN apt-get update && apt-get install -y --no-install-recommends \
        libfreetype6 \
        libjpeg62-turbo \
        libopenjp2-7 \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app

# Install Python dependencies first (layer cache)
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Copy everything else (app.py, templates/, static/)
COPY . .

# Data directories are expected to be mounted as volumes;
# create them so the app works even without mounts
RUN mkdir -p /data/uploads /data/outputs /data/meta

EXPOSE 5000

CMD ["python", "app.py"]
