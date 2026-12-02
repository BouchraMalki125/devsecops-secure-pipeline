FROM python:3.12-alpine

# Pull latest Alpine security patches
RUN apk update && apk upgrade --no-cache

# Create a non-root user (Alpine uses addgroup/adduser)
RUN addgroup -S appuser && adduser -S -G appuser appuser

WORKDIR /app

COPY requirements.txt .
RUN pip install --no-cache-dir --upgrade pip "setuptools>=78.1.1" && \
    pip install --no-cache-dir -r requirements.txt

COPY app.py .


RUN find / -iname "*setuptools*" 2>/dev/null || true

# Switch to non-root user
USER appuser

EXPOSE 5000

CMD ["gunicorn", "--bind", "0.0.0.0:5000", "app:app"]