FROM python:3.9-slim

WORKDIR /app

COPY requirements.txt constraints.txt ./

RUN pip install --no-cache-dir -r requirements.txt -c constraints.txt

COPY . .

EXPOSE 7345

CMD ["python", "manage.py", "runserver", "--host", "0.0.0.0", "--port", "7345"]
