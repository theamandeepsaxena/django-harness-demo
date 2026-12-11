
FROM python:3.14.6-slim

ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1 \
    PIP_NO_CACHE_DIR=1

WORKDIR /app

# Install dependencies from wheels downloaded by Harness
COPY requirements.txt .
COPY wheelhouse/ /wheelhouse/

RUN python -m pip install \
    --no-index \
    --find-links=/wheelhouse \
    -r requirements.txt

# Copy Django application
COPY . .

# Collect static files
RUN python manage.py collectstatic --noinput

EXPOSE 8000

CMD ["gunicorn", "django_harness_demo.wsgi:application", "--bind", "0.0.0.0:8000", "--workers", "2"]
