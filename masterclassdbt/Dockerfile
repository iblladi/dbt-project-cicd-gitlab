FROM python:3.13-slim

# Install system dependencies
RUN apt-get update && apt-get install -y --no-install-recommends \
    git && rm -rf /var/lib/apt/lists/*

# Install poetry
RUN pip install --no-cache-dir poetry

WORKDIR /app

# Copy project
COPY masterclassdbt/ ./

# Install dependencies without creating a virtual environment (simpler in containers)
RUN poetry config virtualenvs.create false && \
    poetry install --no-root --only main

# Set Python to run in unbuffered mode
ENV PYTHONUNBUFFERED=1

# Default command: dbt build
ENTRYPOINT ["dbt"]
CMD ["build"]