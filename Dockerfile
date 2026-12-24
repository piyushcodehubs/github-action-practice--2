FROM python:3.14-slim

WORKDIR /app

RUN addgroup --system appgroup && \
    adduser --system --ingroup appgroup appuser

COPY requirements.txt .

RUN pip install --no-cache-dir --upgrade pip setuptools && \
    pip install --no-cache-dir -r requirements.txt


COPY --chown=appuser:appgroup . . 

USER appuser

EXPOSE 8000

CMD [ "python","manage.py","runserver","0.0.0.0:8000" ]