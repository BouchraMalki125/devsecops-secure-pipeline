FROM python:3.12-alpine

# Pull latest Alpine security patches
RUN apk update && apk upgrade --no-cache

# Create a non-root user (Alpine uses addgroup/adduser)
RUN addgroup -S appuser && adduser -S -G appuser appuser

WORKDIR /app

COPY requirements.txt .
# Install dependencies, then strip pip & ensurepip from the runtime container
RUN pip install --no-cache-dir -r requirements.txt && \
    python -m pip uninstall -y pip && \
    rm -rf /usr/local/lib/python*/ensurepip

COPY app.py .

# Switch to non-root user
USER appuser

EXPOSE 5000

CMD ["gunicorn", "--bind", "0.0.0.0:5000", "app:app"]