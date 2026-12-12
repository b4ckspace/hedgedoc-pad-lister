FROM python:3.15.3-alpine@sha256:f45f653bdb4fe612ace86462b88f185fbcd54d2a000bff80be87fc09e1605732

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
