FROM python:3.11-slim

WORKDIR /app/api

# Copy requirements file first for dependency caching
COPY requirements.txt ./requirements.txt
RUN pip install --no-cache-dir -r requirements.txt

# Copy the API folder (your FastAPI app code)
COPY api ./

# Expose FastAPI port
EXPOSE 8000

# Run FastAPI using its CLI
CMD ["python", "-m", "fastapi", "run", "--app", "app",  "--port", "8000"]
