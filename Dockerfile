FROM python:3.12-slim

WORKDIR /app

# Copy backend and web to image
COPY backend/ /app/
# Also copy web/ so FastAPI can serve static index for local testing (optional in prod)
COPY web/ /app/../web/

# Install deps
RUN pip install --no-cache-dir -r requirements.txt

# Railway/Heroku set PORT env at runtime
ENV HOST=0.0.0.0
ENV API_KEY=changeme
ENV ALLOWED_ORIGINS=*

# Default to port 8000 but will be overridden by platform
ENV PORT=8000
EXPOSE 8000

# Use the dynamic $PORT provided by the platform
CMD ["sh", "-c", "uvicorn main:app --host 0.0.0.0 --port ${PORT}"]