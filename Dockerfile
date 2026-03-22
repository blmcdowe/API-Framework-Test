# Base Python image
FROM python:3.13-slim

# Set working directory inside container
WORKDIR /app

# Copy requirements from project root
COPY requirements.txt ./requirements.txt

# Install dependencies including pytest-html
RUN pip install --no-cache-dir --upgrade pip \
    && pip install --no-cache-dir -r requirements.txt

# Copy the rest of the project into container
COPY . .

# Set PYTHONPATH so utils/ and config/ are importable
ENV PYTHONPATH=/app

# Ensure reports and snapshots folders exist
RUN mkdir -p /app/reports /app/tests/snapshots

# Default command: run all tests in tests/ with HTML + JUnit reports
CMD ["pytest", "-v", "--html=/app/reports/report.html", "--self-contained-html", "--junitxml=/app/reports/junit-report.xml", "/app/tests"]

# script to run test and manually retrieve report: docker run --rm -v ${PWD}\reports:/app/reports api-test-framework; start .\reports\report.html