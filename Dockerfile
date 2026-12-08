FROM python:3.15.2-alpine@sha256:5958ff510401d845cd39ae2c4a56503425026b4a9b344d86df5454918adbee79

RUN adduser -h /app -D padlister

USER padlister
WORKDIR /app

ENV PATH="$PATH:/app/.local/bin"

# renovate: datasource=pypi depName=gunicorn
ARG GUNICORN_VERSION="27.0.1"
RUN pip --no-cache-dir install "gunicorn==${GUNICORN_VERSION}"

COPY requirements.txt ./
RUN pip --no-cache-dir install -r requirements.txt

COPY . .

EXPOSE 8000

CMD ["gunicorn", "hedgedoc_pad_lister:create_app()", "-b", "[::0]"]
