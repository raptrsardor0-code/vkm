FROM python:3.12-slim

# Tizim darajasidagi paketlar: FFmpeg + kerakli kutubxonalar
RUN apt-get update && apt-get install -y --no-install-recommends \
    ffmpeg \
    ca-certificates \
    curl \
    && rm -rf /var/lib/apt/lists/*

# Python sozlamalari
ENV PYTHONUNBUFFERED=1 \
    PYTHONDONTWRITEBYTECODE=1 \
    PIP_NO_CACHE_DIR=1

WORKDIR /app

# Avval faqat requirements (Docker keshidan foydalanish uchun)
COPY requirements.txt .
RUN pip install --upgrade pip && pip install -r requirements.txt

# Keyin qolgan kod
COPY . .

# Ishchi papkalar (bot kodida mkdir bor, lekin ruxsat uchun oldindan yaratamiz)
RUN mkdir -p downloads temp_audio

# Bot polling rejimida ishlaydi — port ochish shart emas
CMD ["python", "bot.py"]
