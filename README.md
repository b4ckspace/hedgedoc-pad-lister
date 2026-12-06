# hedgedoc-pad-lister

List public [HedgeDoc](https://hedgedoc.org) pads, similar to Etherpad pad-lister

## Setup

### Production

Build and run the Docker container:

```
docker build -t hedgedoc-pad-lister .
docker run -d \
    -e 'FLASK_BASE_URL=http://hedgedoc.example.com' \
    -e 'FLASK_SQLALCHEMY_DATABASE_URI=protocol://user:pass@host/db' \
    -e 'FLASK_TIME_ZONE=Europe/Berlin' \
    -p 127.0.0.1:8000:8000 \
    hedgedoc-pad-lister
```

### Development

Create a virtual env and install dependencies:

```
python3 -m venv env
env/bin/pip3 install -r requirements.txt
```

Start database and HedgeDoc:

```
docker compose up -d db pad
export FLASK_SQLALCHEMY_DATABASE_URI="postgresql+psycopg://postgres:unsicher123@localhost/postgres"
```

*Or,* if you prefer using MariaDB:

```
docker compose -f compose.mariadb.yaml up -d db pad
export FLASK_SQLALCHEMY_DATABASE_URI="mysql+pymysql://mariadb:unsicher123@localhost/mariadb"
```

Run app in debug mode:

```
export FLASK_BASE_URL="http://localhost:3000/"
export FLASK_TIME_ZONE="Europe/Berlin"
env/bin/flask --app hedgedoc_pad_lister run --debug
```

## License

* Code licensed under [AGPL-3.0](LICENSE)
* "Comic Neue" licensed under [OFL-1.1](hedgedoc_pad_lister/static/OFL.txt)
* Material Symbols licensed under [Apache-2.0](hedgedoc_pad_lister/static/LICENSE-2.0.txt)
