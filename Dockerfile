FROM python:3.12
# Base Python image. Gives Python inside container

WORKDIR /app
# Working directory.All project files will live here inside container


ENV PYTHONDONTWRITEBYTECODE 1
ENV PYTHONUNBUFFERED 1
# Environment settings.Stops junk files, Shows logs instantly
# Prevent Python from writing .pyc files


COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt
# Install dependencies.installs Django + psycopg2 + others


COPY . .
#  Copy project.brings your Django code into container


EXPOSE 8000
# Open port.allows browser access

CMD ["python", "manage.py", "runserver", "0.0.0.0:7000"]
# Start server automatically.You don’t need to run command manually