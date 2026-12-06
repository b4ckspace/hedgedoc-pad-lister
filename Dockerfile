FROM python:3.15.2-alpine@sha256:0f9552bb28711333da16915ec146f5e6bb44a7fdac9ced15dc17c2e0206346dd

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
