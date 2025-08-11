# Use Python 3.11 slim image
FROM python:3.11-slim

# Set working directory
WORKDIR /app

# Copy requirements first for better caching
COPY ml_sentiment_api/requirements.txt .

# Install Python dependencies
RUN pip install --no-cache-dir -r requirements.txt

# Copy application files
COPY ml_sentiment_api/simple_app.py .
COPY ml_sentiment_api/sentiment_model.pkl .
COPY ml_sentiment_api/tfidf_vectorizer.pkl .

# Copy test files
COPY test_model.py .
COPY test_api.py .

# Expose port
EXPOSE 5000

# Run the application
CMD ["python", "simple_app.py"]
