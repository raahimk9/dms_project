#!/usr/bin/env bash
set -e


# Apply database migrations
python manage.py migrate --noinput
# Collect static (if any)
# python manage.py collectstatic --noinput


# Start processes
# If a command was provided, run it
if [ "$#" -gt 0 ]; then
exec "$@"
fi


exec "$@"