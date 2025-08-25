# Use an official Python base image
FROM python:3.11-slim

# Set environment variables to avoid bytecode and buffer issues
ENV PYTHONDONTWRITEBYTECODE=1
ENV PYTHONUNBUFFERED=1

# Set working directory inside the container
WORKDIR /app

# Install system dependencies (e.g., psycopg2 dependencies)
RUN apt-get update \
  && apt-get install -y build-essential libpq-dev \
  && apt-get clean

# Copy and install Python dependencies
COPY requirements.txt /app/
RUN pip install --upgrade pip \
  && pip install -r requirements.txt

# Copy the rest of the Django project into the container
COPY . /app/

# Expose the port Django will run on
EXPOSE 8000

# Default command (can be overridden in docker-compose or Render)
CMD ["gunicorn", "--bind", "0.0.0.0:8000", "vr_api.wsgi:application"]

