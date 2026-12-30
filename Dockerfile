FROM python:3.13-slim

RUN pip install --no-cache-dir poetry
RUN poetry config virtualenvs.create false

COPY pyproject.toml poetry.lock ./
RUN poetry install --only main --no-root

ADD . .
RUN poetry install --only main

CMD ["bash"]
