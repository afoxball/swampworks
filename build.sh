#!/usr/bin/env bash
# Build the Django app for Render.
# Free web services cannot use preDeployCommand, so migrations run here.
# Render's rootDir is src; this script also works when invoked from the repo root.
set -o errexit

cd "$(dirname "$0")"
if [ -f src/manage.py ]; then
  cd src
fi

pip install -r requirements.txt
python manage.py collectstatic --noinput
python manage.py migrate --noinput
