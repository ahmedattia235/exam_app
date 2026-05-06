FROM python:3.9-slim
WORKDIR /app
COPY . /app
ENV PIP_PROGRESS_BAR=off
RUN pip install --no-cache-dir flask
EXPOSE 8080
CMD ["python", "exam-app.py"]
