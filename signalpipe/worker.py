"""Celery worker entrypoint (skeleton).

Real implementation ships in v1 (Day 3 of engagement).
"""
from celery import Celery

app = Celery(
    "signalpipe",
    broker="redis://redis:6379/0",
    backend="redis://redis:6379/1",
)

app.config_from_object("signalpipe.celery_config")
