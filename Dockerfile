FROM python:3.12-slim
WORKDIR /app
RUN groupadd -g 1001 signalpipe && useradd -u 1001 -g signalpipe -m signalpipe
COPY --chown=signalpipe:signalpipe signalpipe/ /app/signalpipe/
COPY --chown=signalpipe:signalpipe requirements.txt /app/
RUN pip install --no-cache-dir -r requirements.txt
USER signalpipe
CMD ["celery", "-A", "signalpipe.worker", "worker", "--loglevel=INFO", "--concurrency=4"]
