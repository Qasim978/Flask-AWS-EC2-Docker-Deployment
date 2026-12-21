# Use lightwright python image
FROM python:3.10-slim

# Set working directory
WORKDIR /app

# Copy dependency file
COPY requirements.txt .

# Install python dependencies
RUN pip install --no-cache-dir -r requirements.txt

# Copy application files
COPY app.py .

# Expose Flask port
EXPOSE 8000

#Start Flask application
CMD ["python", "app.py"]
